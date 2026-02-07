# Contributing to http-enum-modern

First off, thank you for considering contributing to http-enum-modern! It's people like you that make the cybersecurity community stronger and more effective.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
  - [Reporting Bugs](#reporting-bugs)
  - [Suggesting New Paths](#suggesting-new-paths)
  - [Suggesting Enhancements](#suggesting-enhancements)
  - [Improving Documentation](#improving-documentation)
  - [Submitting Pull Requests](#submitting-pull-requests)
- [Style Guidelines](#style-guidelines)
- [Testing Guidelines](#testing-guidelines)
- [Community](#community)

## Code of Conduct

This project and everyone participating in it is governed by our commitment to:

- **Be respectful**: Treat everyone with respect and professionalism
- **Be constructive**: Provide helpful feedback and suggestions
- **Be ethical**: Use this tool responsibly and legally
- **Be patient**: Help others learn and grow
- **Be collaborative**: Work together to improve the tool

## How Can I Contribute?

### Reporting Bugs

Found a bug? Please help us fix it!

**Before submitting a bug report:**
1. Check the [Issues](../../issues) page to see if it's already reported
2. Try the latest version of the script
3. Collect information about the bug

**How to submit a good bug report:**

Create an issue and include:
- **Clear title**: Describe the problem concisely
- **Description**: What happened vs. what you expected
- **Steps to reproduce**:
  ```
  1. Run command: nmap --script http-enum-modern -p 80 target.com
  2. Observe output showing...
  3. Expected behavior was...
  ```
- **Environment**:
  - Nmap version: `nmap --version`
  - Operating system
  - Script version
- **Output**: Include relevant output (sanitize sensitive data!)
- **Screenshots**: If applicable

**Example bug report:**

```markdown
## Bug: False positive on /api/swagger.json

**Description**
The script reports /api/swagger.json as HIGH risk even when it returns 404.

**Steps to Reproduce**
1. Run: `nmap --script http-enum-modern -p 443 example.com`
2. Script reports: [HIGH] /api/swagger.json - Swagger/OpenAPI API documentation (Status: 404)

**Expected Behavior**
Should not report 404 responses as findings.

**Environment**
- Nmap 7.95
- Ubuntu 22.04
- Script version 2.0.0

**Output**
[Paste sanitized output here]
```

### Suggesting New Paths

Discovered a modern endpoint that should be included? We'd love to hear about it!

**Before suggesting:**
1. Check if the path is already in the script
2. Verify it's relevant to modern (2024+) applications
3. Test it on multiple targets to confirm it's not site-specific

**How to suggest a new path:**

Create an issue with:
- **Path**: The exact path (e.g., `/api/v3/schema.json`)
- **Description**: What information it reveals
- **Risk level**: Suggest CRITICAL/HIGH/MEDIUM/LOW/INFO
- **Technology**: What framework/technology uses it
- **Examples**: Where you've encountered it (sanitized!)
- **Expected status codes**: What indicates a finding (200, 401, 403, etc.)

**Example path suggestion:**

```markdown
## New Path Suggestion: /.next/build-manifest.json

**Path:** `/.next/build-manifest.json`

**Description:** Next.js build manifest - reveals application structure and routes

**Suggested Risk Level:** MEDIUM

**Technology:** Next.js (React framework)

**Expected Status Codes:** 200

**Context:**
Next.js applications by default expose this file which contains:
- All application routes
- Page component mapping
- Build information
- Can help attackers understand the full application structure

**Examples:**
- Found on 15 Next.js sites during testing
- Always located at same path
- Contains sensitive architectural information

**Suggested Entry:**
```lua
{"/.next/build-manifest.json", "Next.js build manifest (application structure)", RISK.MEDIUM, {200}},
```
```

### Suggesting Enhancements

Have an idea to improve the script? Share it!

**Good enhancement suggestions include:**
- New features (e.g., JSON output format)
- Performance improvements
- Better categorization
- Enhanced fingerprinting
- Improved output formatting

**Example enhancement:**

```markdown
## Enhancement: Add JSON Output Format

**Description**
Add support for JSON output to make it easier to integrate with other tools.

**Use Case**
Security teams want to parse results programmatically and feed them into SIEM/ticketing systems.

**Proposed Implementation**
Add script argument: `--script-args http-enum-modern.output=json`

**Benefits**
- Easier integration with automation pipelines
- Better for CI/CD security scanning
- Parseable by other security tools
```

### Improving Documentation

Documentation improvements are always welcome!

**Areas to improve:**
- Fix typos or unclear instructions
- Add usage examples
- Improve installation guides
- Translate to other languages
- Add troubleshooting tips

**How to contribute documentation:**
1. Fork the repository
2. Make your changes to relevant .md files
3. Submit a pull request

### Submitting Pull Requests

Ready to contribute code? Awesome!

**Process:**

1. **Fork the repository**
   - Click "Fork" button on GitHub
   - Clone your fork: `git clone https://github.com/YOUR-USERNAME/http-enum-modern.git`

2. **Create a branch**
   ```bash
   git checkout -b feature/new-api-paths
   # or
   git checkout -b fix/false-positive-bug
   ```

3. **Make your changes**
   - Follow the [Style Guidelines](#style-guidelines)
   - Test your changes thoroughly
   - Update documentation if needed

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add AWS App Runner metadata paths"
   ```
   
   **Good commit messages:**
   - ✅ "Add Terraform Cloud workspace metadata paths"
   - ✅ "Fix false positives on 404 responses"
   - ✅ "Improve GraphQL endpoint detection"
   - ❌ "updates"
   - ❌ "fix stuff"
   - ❌ "changes"

5. **Push to your fork**
   ```bash
   git push origin feature/new-api-paths
   ```

6. **Create Pull Request**
   - Go to your fork on GitHub
   - Click "Pull Request" button
   - Fill in description:
     ```markdown
     ## Description
     Adds detection for AWS App Runner service metadata endpoints
     
     ## Changes
     - Added 5 new paths for App Runner
     - Categorized as MEDIUM risk
     - Added fingerprinting for App Runner detection
     
     ## Testing
     - Tested on 3 App Runner services
     - All paths correctly identified
     - No false positives observed
     
     ## Related Issues
     Closes #42
     ```

7. **Wait for review**
   - Maintainers will review your PR
   - Address any feedback
   - Once approved, it will be merged!

## Style Guidelines

### Lua Code Style

```lua
-- Good: Clear, descriptive variable names
local modern_paths = {
  {"/.env", "Environment configuration file", RISK.CRITICAL, {200}},
}

-- Bad: Unclear abbreviations
local mp = {
  {"/.env", "Env cfg", RISK.CRITICAL, {200}},
}

-- Good: Consistent formatting
{"/path", "Description", RISK.MEDIUM, {200}},

-- Bad: Inconsistent spacing
{"/path","Description" ,RISK.MEDIUM,{200}},
```

### Path Entry Format

When adding paths, follow this format:

```lua
{
  "/exact/path",                    -- Path to check
  "Clear description",              -- What it reveals
  RISK.LEVEL,                       -- CRITICAL/HIGH/MEDIUM/LOW/INFO
  {200, 401, 403}                   -- Expected status codes
}
```

**Guidelines:**
- Path should be exact and lowercase where appropriate
- Description should be clear and concise (under 60 characters)
- Use appropriate risk level (see [Risk Level Guidelines](#risk-level-guidelines))
- Include all relevant status codes that indicate a finding

### Risk Level Guidelines

**CRITICAL** - Immediate security impact:
- Exposed credentials (.env files, AWS credentials)
- Source code exposure (.git directory)
- Database backups with data
- SSH keys

**HIGH** - Significant security concern:
- API documentation revealing all endpoints
- Admin interfaces
- Backup archives
- Database configuration files

**MEDIUM** - Useful reconnaissance information:
- Health/metrics endpoints
- CI/CD configurations
- Framework artifacts
- Source maps

**LOW** - Minor information disclosure:
- robots.txt
- sitemap.xml
- Common static files

**INFO** - General information:
- Version endpoints
- Status pages
- Well-known URIs

### Documentation Style

- Use clear, simple language
- Include code examples
- Format commands as code blocks
- Use bullet points for lists
- Add screenshots when helpful

## Testing Guidelines

**Before submitting a PR, test your changes:**

1. **Syntax test**
   ```bash
   # Verify Lua syntax
   lua -c http-enum-modern.nse
   ```

2. **Nmap integration test**
   ```bash
   # Update script database
   sudo nmap --script-updatedb
   
   # Verify script loads
   nmap --script-help http-enum-modern
   ```

3. **Functional test**
   ```bash
   # Test on a safe target (with permission!)
   nmap --script http-enum-modern -p 80 scanme.nmap.org
   ```

4. **Test new paths**
   - Verify path exists on target platforms
   - Confirm status code expectations
   - Check for false positives
   - Test on at least 3 different targets

5. **Performance test**
   - Ensure scan completes in reasonable time
   - No infinite loops or hangs
   - Memory usage is acceptable

## Community

### Where to Ask Questions

- **GitHub Issues**: For bugs and feature requests
- **GitHub Discussions**: For general questions and ideas
- **Twitter**: Share your findings using #httpEnumModern
- **LinkedIn**: Professional cybersecurity discussions

### Recognition

Contributors will be:
- Listed in the README.md
- Mentioned in release notes
- Credited in the CHANGELOG.md

### Getting Help

Stuck? Need help with your contribution?

1. Check existing documentation
2. Look at previous pull requests for examples
3. Ask in GitHub Discussions
4. Reach out to maintainers

## Thank You!

Your contributions make the cybersecurity community stronger. Every path added, bug fixed, or documentation improved helps security professionals worldwide defend their systems better.

**Happy Contributing! 🚀**

---

*Remember: All contributions should support ethical, authorized security testing only.*
