# Changelog

All notable changes to http-enum-modern.nse will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-02-07

### Added
- Complete rewrite for modern web application architectures (2026)
- **100+ modern web paths** covering contemporary attack surfaces
- **Risk-based categorization system**: CRITICAL, HIGH, MEDIUM, LOW, INFO
- **Technology fingerprinting** - automatically detects:
  - Frontend frameworks: React, Vue.js, Angular, Next.js, Nuxt.js, TypeScript, Webpack
  - Backend frameworks: Spring Boot, Django, Flask, PHP, Node.js
  - Cloud/DevOps: Docker, Kubernetes, GitLab CI, GitHub Actions, Jenkins, Terraform
  - API technologies: GraphQL, OpenAPI/Swagger
- **Modern API endpoint detection**:
  - REST API documentation endpoints
  - GraphQL endpoints and playgrounds
  - OpenAPI/Swagger specifications
  - API versioning paths (v1, v2, v3)
- **Cloud-native service detection**:
  - Kubernetes health/readiness/liveness probes
  - Prometheus metrics endpoints
  - Spring Boot Actuator endpoints
  - Docker and container metadata
- **CI/CD pipeline artifact detection**:
  - GitHub Actions workflows
  - GitLab CI configurations
  - Jenkins files
  - Azure Pipelines
  - CircleCI configs
  - Bitbucket Pipelines
- **Modern JavaScript framework artifacts**:
  - React, Vue, Angular build artifacts
  - Webpack configurations
  - Next.js/Nuxt.js configs
  - Source maps (.js.map files)
  - Package manifests (package.json, yarn.lock)
  - TypeScript configurations
- **Infrastructure-as-Code file detection**:
  - Terraform state files and configurations
  - AWS CloudFormation templates
  - Ansible playbooks
- **Environment and configuration file detection**:
  - .env files (production, development, staging, local)
  - Configuration files (config.json, config.yml)
  - Database configuration files
  - Cloud provider credentials
- **Source code exposure detection**:
  - .git directory exposure
  - .gitignore files
  - Source control metadata
- **Security policy files**:
  - .well-known/security.txt
  - CORS policies
  - CSP reporting endpoints

### Changed
- Completely rewrote path enumeration database for 2026 applications
- Paths organized by risk level for better prioritization
- Improved output formatting with clear risk labels
- Enhanced status code filtering for more accurate results
- Better handling of expected vs. unexpected status codes
- Optimized request patterns for modern web servers

### Improved
- Documentation with comprehensive usage examples
- Installation instructions for multiple platforms
- Performance guidelines and rate limiting advice
- Ethical use guidelines and legal notices

### Removed
- Legacy paths that are no longer relevant to modern applications
- Outdated CMS-specific paths (moved to specialized scripts)
- Paths targeting deprecated technologies

## [1.0.0] - 2010-2015

### Original Release
- Original http-enum.nse by Ange Gutek and Ron Bowes
- Basic directory enumeration
- Classic web paths and admin interfaces
- Traditional CMS detection (WordPress, Joomla, Drupal)
- Server-side includes and CGI scripts

---

## Roadmap

### Planned for Future Releases

#### [2.1.0] - Planned
- Add serverless function metadata paths (AWS Lambda, Azure Functions, Google Cloud Functions)
- Enhanced gRPC-Web endpoint detection
- WebAssembly artifact detection
- Modern authentication endpoint detection (OAuth, OIDC)
- Rate limiting with adaptive delays
- Output formats: JSON, XML, CSV

#### [2.2.0] - Planned
- Machine learning model artifact detection
- Jupyter notebook exposure detection
- Data pipeline artifact detection (Airflow, Prefect)
- Message queue admin interfaces (RabbitMQ, Kafka)
- Database admin interfaces (MongoDB, Redis, Elasticsearch)

#### [3.0.0] - Future
- Integration with vulnerability databases
- Automatic exploit suggestion based on findings
- Custom wordlist support
- Multi-threaded scanning for improved performance
- Plugin architecture for community extensions

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to suggest new paths or improvements.

## Versioning

We use [SemVer](http://semver.org/) for versioning:
- MAJOR version for incompatible changes
- MINOR version for new functionality in a backwards compatible manner
- PATCH version for backwards compatible bug fixes
