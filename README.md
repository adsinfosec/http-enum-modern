# http-enum-modern.nse - Modernized HTTP Enumeration for Nmap

## Overview

`http-enum-modern.nse` is a complete rewrite of the classic `http-enum.nse` script, designed to detect modern web application attack surfaces that didn't exist when the original script was written.

This script detects:
- **API endpoints** (REST, GraphQL, OpenAPI/Swagger documentation)
- **Cloud-native artifacts** (Kubernetes health checks, metrics endpoints)
- **Modern JavaScript frameworks** (React, Vue, Angular, Next.js build artifacts)
- **CI/CD pipelines** (GitHub Actions, GitLab CI, Jenkins, Azure DevOps)
- **Container configurations** (Docker, Kubernetes manifests)
- **Infrastructure-as-Code** (Terraform, CloudFormation, Ansible)
- **Environment files** (.env files, configuration files with secrets)
- **Source code exposure** (.git directories, source maps)

## Installation

### Quick Installation

1. Copy the script to your Nmap scripts directory:

```bash
# On Linux/macOS
sudo cp http-enum-modern.nse /usr/share/nmap/scripts/

# On Windows
copy http-enum-modern.nse C:\Program Files (x86)\Nmap\scripts\

# Update the script database
nmap --script-updatedb
```

### Alternative: Run from Custom Directory

```bash
# Run without installing
nmap --script /path/to/http-enum-modern.nse -p 80,443 target.com
```

## Usage

### Basic Scan

```bash
nmap --script http-enum-modern -p 80,443,8080 target.com
```

### With All Script Arguments

```bash
nmap --script http-enum-modern \
  --script-args http-enum-modern.basepath=/app/ \
  -p 80 target.com
```

### Scan Multiple Targets

```bash
nmap --script http-enum-modern -p 80,443 -iL targets.txt
```

### Combined with Other Scripts

```bash
nmap --script http-enum-modern,http-title,http-headers -p 80,443 target.com
```

## Script Arguments

| Argument | Description | Default |
|----------|-------------|---------|
| `basepath` | Base path to prepend to all enumeration paths | `/` |
| `displayall` | Show all paths regardless of status code | `false` |
| `fingerprintonly` | Only perform technology fingerprinting | `false` |

### Examples with Arguments

```bash
# Scan a subdirectory
nmap --script http-enum-modern --script-args http-enum-modern.basepath=/admin/ target.com

# Show all attempted paths (useful for debugging)
nmap --script http-enum-modern --script-args http-enum-modern.displayall=true target.com

# Only fingerprint technologies, skip path enumeration
nmap --script http-enum-modern --script-args http-enum-modern.fingerprintonly=true target.com
```

## Output Format

The script categorizes findings by risk level:

- **[CRITICAL]** - Exposed secrets, credentials, source code (immediate security risk)
- **[HIGH]** - API documentation, admin interfaces, sensitive backups
- **[MEDIUM]** - Cloud-native endpoints, CI/CD configs, framework artifacts
- **[LOW]** - Common files (robots.txt, sitemap.xml)
- **[INFO]** - General enumeration results

### Sample Output

```
PORT   STATE SERVICE
80/tcp open  http
| http-enum-modern:
|   [CRITICAL] /.env - Environment configuration file (may contain secrets) (Status: 200, Size: 1847 bytes)
|   [CRITICAL] /.git/config - Git repository configuration (Status: 200, Size: 257 bytes)
|   [HIGH] /api/swagger.json - Swagger/OpenAPI API documentation (Status: 200, Size: 15432 bytes)
|   [HIGH] /graphql - GraphQL endpoint (Status: 200, Size: 98 bytes)
|   [MEDIUM] /actuator/health - Spring Boot health endpoint (Status: 200, Size: 156 bytes)
|   [MEDIUM] /.gitlab-ci.yml - GitLab CI/CD configuration (Status: 200, Size: 892 bytes)
|   [LOW] /robots.txt - Robots exclusion file (Status: 200, Size: 341 bytes)
|   Summary: Found 7 interesting paths
|   Technologies:
|     GitLab CI/CD
|     GraphQL
|     OpenAPI/Swagger
|_    Spring Boot
```

## What's Different from Original http-enum.nse?

### Original Script Focus (2010-2015)
- Traditional web directories (/admin, /backup, /config)
- Classic CMS installations (WordPress, Joomla, Drupal)
- Basic file types (.php, .asp, .jsp)
- Server-side includes and CGI scripts

### Modern Script Focus (2026)
- **API-First Architecture**: GraphQL, REST API docs, OpenAPI specifications
- **Cloud-Native**: Kubernetes health checks, Prometheus metrics, service meshes
- **Modern JavaScript**: React/Vue/Angular artifacts, webpack configs, source maps
- **DevOps/CI/CD**: GitHub Actions, GitLab CI, Jenkins pipelines, Docker configs
- **Serverless**: AWS Lambda metadata, Azure Functions, Google Cloud Functions
- **Infrastructure-as-Code**: Terraform states, CloudFormation templates
- **Security Files**: .env files, credential files, exposed secrets

## Detected Paths Categories

The script checks **100+ modern paths** across these categories:

1. **Environment & Configuration** (20+ paths)
   - .env files (production, development, staging)
   - config.json/yml/yaml
   - Database configurations
   - Cloud provider credentials

2. **API Documentation** (15+ paths)
   - Swagger/OpenAPI specs
   - GraphQL endpoints and playgrounds
   - API versioning (v1, v2, v3)
   - REST API documentation

3. **Source Code & Version Control** (10+ paths)
   - .git directory exposure
   - Source maps (.js.map files)
   - Package manifests (package.json, composer.json)

4. **CI/CD Pipelines** (15+ paths)
   - GitHub Actions workflows
   - GitLab CI configurations
   - Jenkins files
   - Azure Pipelines
   - CircleCI configs

5. **Cloud & Container** (20+ paths)
   - Docker files and compose configs
   - Kubernetes manifests
   - Health/readiness/liveness probes
   - Metrics endpoints (Prometheus)

6. **Framework-Specific** (25+ paths)
   - Spring Boot Actuator
   - Next.js/Nuxt.js configs
   - Webpack configurations
   - TypeScript configs

7. **Infrastructure-as-Code** (10+ paths)
   - Terraform state files
   - CloudFormation templates
   - Ansible playbooks

## Technology Fingerprinting

The script automatically identifies technologies based on discovered artifacts:

- **Frontend**: React, Vue.js, Angular, Next.js, Nuxt.js, TypeScript, Webpack
- **Backend**: Spring Boot, Django, Flask, PHP, Node.js
- **Cloud/DevOps**: Docker, Kubernetes, GitLab CI, GitHub Actions, Jenkins, Terraform
- **APIs**: GraphQL, OpenAPI/Swagger

## Performance Considerations

- **Request Volume**: The script makes 100+ HTTP requests per target
- **Rate Limiting**: Some WAFs may block rapid requests - consider using `--max-rate`
- **Parallel Scanning**: Use `-T4` or `-T5` for faster scans (but noisier)
- **Timeout**: Default Nmap timeouts apply; adjust with `--host-timeout` if needed

### Optimized Scan Example

```bash
# Fast but aggressive scan
nmap --script http-enum-modern -T4 --max-rate 50 -p 80,443 target.com

# Slower, stealthier scan
nmap --script http-enum-modern -T2 --max-rate 10 -p 80,443 target.com
```

## Ethical Use & Legal Notice

**This tool is for authorized security testing only.**

- ✅ Use on systems you own or have explicit permission to test
- ✅ Use during authorized penetration tests and bug bounty programs
- ✅ Use for security research in controlled environments
- ❌ Do not use on systems without authorization
- ❌ Do not use for malicious purposes

**Unauthorized scanning may be illegal in your jurisdiction.**

## Integration with Security Workflows

### Bug Bounty Programs

```bash
# Quick reconnaissance on a bug bounty target
nmap --script http-enum-modern -p 80,443,8080,8443 -oN recon.txt target.bugbounty.com
```

### Penetration Testing

```bash
# Comprehensive scan with multiple scripts
nmap --script http-enum-modern,http-shellshock,http-vuln-* -p 80,443 target.com -oA pentest-results
```

### CI/CD Security Scanning

```bash
# Scan staging environment before production deployment
nmap --script http-enum-modern -p 443 staging.example.com -oX scan-results.xml
```

## Customization

### Adding Your Own Paths

Edit the `modern_paths` table in the script:

```lua
local modern_paths = {
  -- Add your custom paths here
  {"/your/custom/path", "Description", RISK.HIGH, {200}},
  {"/another/path", "Another description", RISK.MEDIUM, {200, 403}},
  
  -- Existing paths...
}
```

### Adjusting Risk Levels

Modify risk categorization based on your organization's priorities:

```lua
-- Change from MEDIUM to HIGH if your org uses Terraform extensively
{"/terraform.tfstate", "Terraform state file", RISK.HIGH, {200}},
```

## Troubleshooting

### No Results Found

1. **Check connectivity**: Ensure the target is reachable
2. **Verify ports**: Confirm web service is running on scanned ports
3. **Check basepath**: If app runs in subdirectory, use `--script-args basepath=/app/`
4. **WAF/Filtering**: Some security tools may block Nmap's user agent

### False Positives

- Some paths may exist but return generic error pages
- Use `displayall=true` to see all responses and adjust as needed
- Cross-reference findings with manual testing

### Script Not Running

```bash
# Verify script exists
nmap --script-help http-enum-modern

# Update script database
nmap --script-updatedb

# Run with debugging
nmap --script http-enum-modern -p 80 --script-trace target.com
```

## Contributing

This script is designed to evolve with modern web technologies. Contributions are welcome:

1. **New Paths**: Add modern endpoints you've discovered
2. **Technology Fingerprinting**: Improve framework/tech detection
3. **Performance**: Optimize request patterns
4. **Documentation**: Improve usage examples

## Version History

- **v2.0 (2026)**: Complete rewrite for modern infrastructure
  - Added 100+ modern paths
  - Implemented risk-based categorization
  - Added technology fingerprinting
  - Cloud-native and container support
  - Modern JavaScript framework detection

- **v1.0 (2010-2015)**: Original http-enum.nse by Ange Gutek

## License

Same as Nmap - See https://nmap.org/book/man-legal.html

## Author

Modernized by Amandeep Singh for 2026 infrastructure based on original work by Ange Gutek and Ron Bowes.

## Support & Community

- **Issues**: Report bugs or request features
- **Discussions**: Share findings and use cases
- **Pull Requests**: Submit improvements

---

**Remember**: With great scanning power comes great responsibility. Always obtain proper authorization before testing.
