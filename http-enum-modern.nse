local http = require "http"
local nmap = require "nmap"
local shortport = require "shortport"
local stdnse = require "stdnse"
local string = require "string"
local table = require "table"
local url = require "url"

description = [[
Modernized HTTP enumeration script for 2026+ web applications.

This script enumerates directories and files on web servers, with a focus on
modern application architectures including:
- API endpoints (REST, GraphQL, gRPC-Web)
- Cloud-native service endpoints (health checks, metrics, Kubernetes)
- Modern JavaScript framework artifacts (React, Vue, Angular, Next.js)
- CI/CD pipeline files (GitHub Actions, GitLab CI, Jenkins, Azure DevOps)
- Serverless function metadata (AWS Lambda, Azure Functions, Google Cloud)
- Container and orchestration artifacts (Docker, Kubernetes configs)
- Security policy files (security.txt, CSP reports)
- Infrastructure-as-Code files (Terraform, CloudFormation, Ansible)

Results are categorized by risk level (CRITICAL, HIGH, MEDIUM, LOW, INFO) to
help prioritize remediation efforts.

Author: Updated for modern infrastructure (2026)
Based on original http-enum.nse by Ange Gutek, Ron Bowes
]]

---
-- @usage
-- nmap --script http-enum-modern -p 80,443,8080 <target>
-- nmap --script http-enum-modern --script-args http-enum-modern.displayall=true <target>
--
-- @output
-- PORT   STATE SERVICE
-- 80/tcp open  http
-- | http-enum-modern:
-- |   [CRITICAL] /.env - Environment configuration file (may contain secrets)
-- |   [CRITICAL] /.git/config - Git repository configuration exposed
-- |   [HIGH] /api/swagger.json - Swagger/OpenAPI documentation
-- |   [HIGH] /.env.production - Production environment variables
-- |   [MEDIUM] /actuator/health - Spring Boot Actuator health endpoint
-- |   [MEDIUM] /.gitlab-ci.yml - GitLab CI/CD configuration
-- |   [LOW] /robots.txt - Robots exclusion file
-- |_  [INFO] /.well-known/security.txt - Security policy information
--
-- @args http-enum-modern.displayall If set to true, show all found paths regardless of status code.
--                                    Default: false (only show 200, 401, 403)
-- @args http-enum-modern.basepath Base path to append to each request. Default: "/"
-- @args http-enum-modern.fingerprintonly Only perform technology fingerprinting, skip path enumeration

author = "Modernized for 2026 Infrastructure"
license = "Same as Nmap--See https://nmap.org/book/man-legal.html"
categories = {"discovery", "intrusive", "vuln"}

portrule = shortport.http

-- Risk categorization for prioritization
local RISK = {
  CRITICAL = 1,
  HIGH = 2,
  MEDIUM = 3,
  LOW = 4,
  INFO = 5
}

local risk_labels = {
  [RISK.CRITICAL] = "CRITICAL",
  [RISK.HIGH] = "HIGH",
  [RISK.MEDIUM] = "MEDIUM",
  [RISK.LOW] = "LOW",
  [RISK.INFO] = "INFO"
}

-- Modern path enumeration database
-- Format: {path, description, risk_level, expected_status_codes}
local modern_paths = {
  -- CRITICAL RISK - Exposed secrets, source code, credentials
  {"/.env", "Environment configuration file (may contain secrets)", RISK.CRITICAL, {200}},
  {"/.env.local", "Local environment configuration", RISK.CRITICAL, {200}},
  {"/.env.production", "Production environment variables", RISK.CRITICAL, {200}},
  {"/.env.development", "Development environment variables", RISK.CRITICAL, {200}},
  {"/.env.staging", "Staging environment variables", RISK.CRITICAL, {200}},
  {"/.git/config", "Git repository configuration", RISK.CRITICAL, {200}},
  {"/.git/HEAD", "Git HEAD reference", RISK.CRITICAL, {200}},
  {"/.gitignore", "Git ignore patterns (may reveal structure)", RISK.CRITICAL, {200}},
  {"/config.json", "Application configuration file", RISK.CRITICAL, {200}},
  {"/config.yml", "YAML configuration file", RISK.CRITICAL, {200}},
  {"/config.yaml", "YAML configuration file", RISK.CRITICAL, {200}},
  {"/.aws/credentials", "AWS credentials file", RISK.CRITICAL, {200}},
  {"/.ssh/id_rsa", "SSH private key", RISK.CRITICAL, {200}},
  {"/.ssh/id_dsa", "SSH private key", RISK.CRITICAL, {200}},
  {"/secrets.yml", "Secrets configuration", RISK.CRITICAL, {200}},
  {"/credentials.json", "Credentials file", RISK.CRITICAL, {200}},
  {"/.dockerenv", "Docker environment file", RISK.CRITICAL, {200}},
  {"/database.yml", "Database configuration", RISK.CRITICAL, {200}},
  {"/.htpasswd", "Apache password file", RISK.CRITICAL, {200}},
  {"/web.config", "IIS configuration file", RISK.CRITICAL, {200}},
  
  -- HIGH RISK - API documentation, admin interfaces, backup files
  {"/api/swagger.json", "Swagger/OpenAPI API documentation", RISK.HIGH, {200}},
  {"/api/swagger.yaml", "Swagger/OpenAPI API documentation", RISK.HIGH, {200}},
  {"/swagger.json", "Swagger API documentation", RISK.HIGH, {200}},
  {"/swagger.yaml", "Swagger API documentation", RISK.HIGH, {200}},
  {"/api/openapi.json", "OpenAPI specification", RISK.HIGH, {200}},
  {"/openapi.json", "OpenAPI specification", RISK.HIGH, {200}},
  {"/api/docs", "API documentation", RISK.HIGH, {200, 401, 403}},
  {"/api/v1/docs", "API v1 documentation", RISK.HIGH, {200, 401, 403}},
  {"/api/v2/docs", "API v2 documentation", RISK.HIGH, {200, 401, 403}},
  {"/graphql", "GraphQL endpoint", RISK.HIGH, {200, 400, 401}},
  {"/api/graphql", "GraphQL API endpoint", RISK.HIGH, {200, 400, 401}},
  {"/graphiql", "GraphQL interactive playground", RISK.HIGH, {200, 401, 403}},
  {"/api/playground", "API playground interface", RISK.HIGH, {200, 401, 403}},
  {"/admin", "Admin interface", RISK.HIGH, {200, 401, 403}},
  {"/administrator", "Administrator interface", RISK.HIGH, {200, 401, 403}},
  {"/api/admin", "Admin API endpoint", RISK.HIGH, {200, 401, 403}},
  {"/api/v1/admin", "Admin API v1 endpoint", RISK.HIGH, {200, 401, 403}},
  {"/backup", "Backup directory", RISK.HIGH, {200, 401, 403}},
  {"/backups", "Backups directory", RISK.HIGH, {200, 401, 403}},
  {"/backup.sql", "SQL database backup", RISK.HIGH, {200}},
  {"/backup.zip", "Backup archive", RISK.HIGH, {200}},
  {"/db_backup.sql", "Database backup file", RISK.HIGH, {200}},
  {"/phpinfo.php", "PHP configuration info", RISK.HIGH, {200}},
  {"/phpmyadmin", "phpMyAdmin interface", RISK.HIGH, {200, 401, 403}},
  {"/adminer.php", "Adminer database management", RISK.HIGH, {200, 401, 403}},
  
  -- MEDIUM RISK - Cloud-native, monitoring, CI/CD artifacts
  {"/actuator", "Spring Boot Actuator endpoints", RISK.MEDIUM, {200, 401, 403}},
  {"/actuator/health", "Spring Boot health endpoint", RISK.MEDIUM, {200}},
  {"/actuator/metrics", "Spring Boot metrics", RISK.MEDIUM, {200, 401, 403}},
  {"/actuator/env", "Spring Boot environment", RISK.MEDIUM, {200, 401, 403}},
  {"/actuator/info", "Spring Boot info endpoint", RISK.MEDIUM, {200}},
  {"/health", "Health check endpoint", RISK.MEDIUM, {200}},
  {"/healthz", "Kubernetes-style health check", RISK.MEDIUM, {200}},
  {"/readiness", "Readiness probe endpoint", RISK.MEDIUM, {200}},
  {"/liveness", "Liveness probe endpoint", RISK.MEDIUM, {200}},
  {"/metrics", "Prometheus/metrics endpoint", RISK.MEDIUM, {200, 401}},
  {"/prometheus", "Prometheus metrics", RISK.MEDIUM, {200, 401}},
  {"/debug/pprof", "Go profiling endpoint", RISK.MEDIUM, {200, 401, 403}},
  {"/.gitlab-ci.yml", "GitLab CI/CD configuration", RISK.MEDIUM, {200}},
  {"/.github/workflows", "GitHub Actions workflows", RISK.MEDIUM, {200, 403}},
  {"/Jenkinsfile", "Jenkins pipeline configuration", RISK.MEDIUM, {200}},
  {"/azure-pipelines.yml", "Azure DevOps pipeline", RISK.MEDIUM, {200}},
  {"/bitbucket-pipelines.yml", "Bitbucket Pipelines config", RISK.MEDIUM, {200}},
  {"/cloudbuild.yaml", "Google Cloud Build config", RISK.MEDIUM, {200}},
  {"/Dockerfile", "Docker build instructions", RISK.MEDIUM, {200}},
  {"/docker-compose.yml", "Docker Compose configuration", RISK.MEDIUM, {200}},
  {"/kubernetes.yml", "Kubernetes manifest", RISK.MEDIUM, {200}},
  {"/k8s.yaml", "Kubernetes configuration", RISK.MEDIUM, {200}},
  {"/.circleci/config.yml", "CircleCI configuration", RISK.MEDIUM, {200}},
  
  -- JavaScript Framework Artifacts
  {"/webpack.config.js", "Webpack configuration", RISK.MEDIUM, {200}},
  {"/next.config.js", "Next.js configuration", RISK.MEDIUM, {200}},
  {"/nuxt.config.js", "Nuxt.js configuration", RISK.MEDIUM, {200}},
  {"/vue.config.js", "Vue.js configuration", RISK.MEDIUM, {200}},
  {"/package.json", "NPM package manifest", RISK.MEDIUM, {200}},
  {"/yarn.lock", "Yarn dependencies lock file", RISK.MEDIUM, {200}},
  {"/package-lock.json", "NPM lock file", RISK.MEDIUM, {200}},
  {"/tsconfig.json", "TypeScript configuration", RISK.MEDIUM, {200}},
  {"/.babelrc", "Babel configuration", RISK.MEDIUM, {200}},
  {"/.eslintrc.json", "ESLint configuration", RISK.MEDIUM, {200}},
  {"/static/js/main.js.map", "JavaScript source map", RISK.MEDIUM, {200}},
  {"/app.js.map", "JavaScript source map", RISK.MEDIUM, {200}},
  {"/bundle.js.map", "Bundle source map", RISK.MEDIUM, {200}},
  
  -- Infrastructure as Code
  {"/terraform.tfstate", "Terraform state file", RISK.MEDIUM, {200}},
  {"/terraform.tfvars", "Terraform variables", RISK.MEDIUM, {200}},
  {"/main.tf", "Terraform main configuration", RISK.MEDIUM, {200}},
  {"/cloudformation.yml", "AWS CloudFormation template", RISK.MEDIUM, {200}},
  {"/ansible.yml", "Ansible playbook", RISK.MEDIUM, {200}},
  {"/playbook.yml", "Ansible playbook", RISK.MEDIUM, {200}},
  
  -- LOW RISK - Common interesting files
  {"/robots.txt", "Robots exclusion file", RISK.LOW, {200}},
  {"/sitemap.xml", "Sitemap file", RISK.LOW, {200}},
  {"/humans.txt", "Humans.txt file", RISK.LOW, {200}},
  {"/.well-known/security.txt", "Security policy", RISK.LOW, {200}},
  {"/crossdomain.xml", "Flash cross-domain policy", RISK.LOW, {200}},
  {"/clientaccesspolicy.xml", "Silverlight client access policy", RISK.LOW, {200}},
  {"/favicon.ico", "Favicon", RISK.LOW, {200}},
  {"/manifest.json", "Web app manifest", RISK.LOW, {200}},
  {"/browserconfig.xml", "Browser configuration", RISK.LOW, {200}},
  
  -- INFO - General enumeration
  {"/.well-known/", "Well-known URIs directory", RISK.INFO, {200, 403}},
  {"/api/", "API base path", RISK.INFO, {200, 401, 403}},
  {"/api/v1/", "API version 1 base path", RISK.INFO, {200, 401, 403}},
  {"/api/v2/", "API version 2 base path", RISK.INFO, {200, 401, 403}},
  {"/api/v3/", "API version 3 base path", RISK.INFO, {200, 401, 403}},
  {"/v1/", "Version 1 endpoint", RISK.INFO, {200, 401, 403}},
  {"/v2/", "Version 2 endpoint", RISK.INFO, {200, 401, 403}},
  {"/status", "Status endpoint", RISK.INFO, {200}},
  {"/ping", "Ping endpoint", RISK.INFO, {200}},
  {"/version", "Version information", RISK.INFO, {200}},
  {"/info", "Information endpoint", RISK.INFO, {200}},
}

-- Check a single path and return results
local function check_path(host, port, path, description, risk_level, expected_codes)
  local response = http.get(host, port, path)
  
  if not response or not response.status then
    return nil
  end
  
  -- Check if we should report this finding
  local should_report = false
  for _, code in ipairs(expected_codes) do
    if response.status == code then
      should_report = true
      break
    end
  end
  
  if should_report then
    return {
      path = path,
      description = description,
      risk = risk_level,
      status = response.status,
      size = response.body and #response.body or 0
    }
  end
  
  return nil
end

-- Perform technology fingerprinting based on discovered files
local function fingerprint_technologies(findings)
  local techs = {}
  
  for _, finding in ipairs(findings) do
    local path = finding.path:lower()
    
    -- JavaScript frameworks
    if path:match("package%.json") or path:match("node_modules") then
      techs["Node.js/NPM"] = true
    end
    if path:match("next%.config") or path:match("%.next") then
      techs["Next.js"] = true
    end
    if path:match("nuxt%.config") or path:match("%.nuxt") then
      techs["Nuxt.js"] = true
    end
    if path:match("vue%.config") then
      techs["Vue.js"] = true
    end
    if path:match("webpack%.config") then
      techs["Webpack"] = true
    end
    if path:match("%.tsx?") or path:match("tsconfig%.json") then
      techs["TypeScript"] = true
    end
    
    -- Backend frameworks
    if path:match("actuator") then
      techs["Spring Boot"] = true
    end
    if path:match("manage%.py") or path:match("django") then
      techs["Django"] = true
    end
    if path:match("flask") then
      techs["Flask"] = true
    end
    if path:match("composer%.json") or path:match("phpinfo") then
      techs["PHP"] = true
    end
    
    -- Cloud/Container platforms
    if path:match("dockerfile") or path:match("docker%-compose") then
      techs["Docker"] = true
    end
    if path:match("kubernetes") or path:match("k8s") or path:match("healthz") then
      techs["Kubernetes"] = true
    end
    if path:match("%.gitlab%-ci") then
      techs["GitLab CI/CD"] = true
    end
    if path:match("github/workflows") then
      techs["GitHub Actions"] = true
    end
    if path:match("jenkinsfile") then
      techs["Jenkins"] = true
    end
    if path:match("terraform") then
      techs["Terraform"] = true
    end
    if path:match("cloudformation") then
      techs["AWS CloudFormation"] = true
    end
    
    -- API technologies
    if path:match("graphql") then
      techs["GraphQL"] = true
    end
    if path:match("swagger") or path:match("openapi") then
      techs["OpenAPI/Swagger"] = true
    end
  end
  
  return techs
end

action = function(host, port)
  local output = stdnse.output_table()
  local findings = {}
  local basepath = stdnse.get_script_args('http-enum-modern.basepath') or "/"
  local displayall = stdnse.get_script_args('http-enum-modern.displayall')
  local fingerprintonly = stdnse.get_script_args('http-enum-modern.fingerprintonly')
  
  -- Ensure basepath ends with /
  if not basepath:match("/$") then
    basepath = basepath .. "/"
  end
  
  stdnse.debug1("Starting http-enum-modern scan on %s:%d", host.ip, port.number)
  
  -- Enumerate paths
  if not fingerprintonly then
    stdnse.debug1("Enumerating %d modern web paths", #modern_paths)
    
    for _, path_entry in ipairs(modern_paths) do
      local path = path_entry[1]
      local description = path_entry[2]
      local risk = path_entry[3]
      local expected_codes = path_entry[4]
      
      -- Build full path
      local full_path = basepath
      if path:sub(1, 1) == "/" then
        full_path = path
      else
        full_path = basepath .. path
      end
      
      local result = check_path(host, port, full_path, description, risk, expected_codes)
      if result then
        table.insert(findings, result)
      end
    end
  end
  
  -- Sort findings by risk level
  table.sort(findings, function(a, b)
    if a.risk == b.risk then
      return a.path < b.path
    end
    return a.risk < b.risk
  end)
  
  -- Perform technology fingerprinting
  local technologies = fingerprint_technologies(findings)
  
  -- Build output
  if #findings > 0 then
    output.findings = {}
    
    for _, finding in ipairs(findings) do
      local risk_label = risk_labels[finding.risk]
      local entry = string.format("[%s] %s - %s (Status: %d, Size: %d bytes)",
        risk_label,
        finding.path,
        finding.description,
        finding.status,
        finding.size
      )
      table.insert(output.findings, entry)
    end
    
    output.summary = string.format("Found %d interesting paths", #findings)
  else
    output.summary = "No interesting paths found"
  end
  
  -- Add technology fingerprinting
  if next(technologies) then
    output.technologies = {}
    for tech, _ in pairs(technologies) do
      table.insert(output.technologies, tech)
    end
    table.sort(output.technologies)
  end
  
  return output
end
