# Step-by-Step Guide: Uploading http-enum-modern.nse to GitHub

This guide will walk you through creating a GitHub repository and uploading your modernized Nmap script.

---

## Prerequisites

- A GitHub account (create one at https://github.com if you don't have one)
- Git installed on your computer (download from https://git-scm.com if needed)
- The files you want to upload (http-enum-modern.nse and README)

---

## Option 1: Using GitHub Web Interface (Easiest - No Git Installation Required)

### Step 1: Create a New Repository

1. Go to **GitHub.com** and log in
2. Click the **"+"** icon in the top-right corner
3. Select **"New repository"**

### Step 2: Configure Your Repository

Fill in the following details:

- **Repository name**: `http-enum-modern` or `nmap-http-enum-modern`
- **Description**: "Modernized HTTP enumeration script for Nmap - detects 2026 web application attack surfaces"
- **Visibility**: Choose **Public** (so community can use it)
- **Initialize options**:
  - ✅ Check "Add a README file"
  - ✅ Add .gitignore: Select "None" (we don't need it)
  - ✅ Choose a license: Select **"MIT License"** (allows others to use/modify)

4. Click **"Create repository"**

### Step 3: Upload Your Files

1. You'll see your new repository page
2. Click **"Add file"** button → **"Upload files"**
3. **Drag and drop** or **choose files**:
   - `http-enum-modern.nse`
   - Optionally upload additional documentation files

4. Scroll down to **"Commit changes"** section
5. In the commit message, write: `Add modernized HTTP enumeration script for Nmap`
6. Click **"Commit changes"** (green button)

### Step 4: Update the README

1. Click on the **"README.md"** file in your repository
2. Click the **pencil icon** (✏️) to edit
3. **Delete** the default content
4. **Copy and paste** the entire content from `README-http-enum-modern.md` file
5. Scroll down and click **"Commit changes"**
6. Add commit message: `Update README with comprehensive documentation`
7. Click **"Commit changes"**

### Step 5: Add Additional Files (Optional but Recommended)

**A. Create a CHANGELOG.md**

1. Click **"Add file"** → **"Create new file"**
2. Name it: `CHANGELOG.md`
3. Add this content:

```markdown
# Changelog

## [2.0.0] - 2026-02-07

### Added
- Complete rewrite for modern web application architectures
- 100+ modern web paths (API endpoints, cloud-native, CI/CD artifacts)
- Risk-based categorization (CRITICAL, HIGH, MEDIUM, LOW, INFO)
- Technology fingerprinting for modern frameworks
- Support for GraphQL, OpenAPI/Swagger endpoints
- Cloud-native service detection (Kubernetes, Docker)
- Modern JavaScript framework artifacts (React, Vue, Angular, Next.js)
- CI/CD pipeline file detection (GitHub Actions, GitLab CI, Jenkins)
- Infrastructure-as-Code file detection (Terraform, CloudFormation)
- Environment file detection (.env files and configs)

### Changed
- Completely rewrote path enumeration database for 2026 applications
- Improved output formatting with risk categorization
- Enhanced status code filtering for better accuracy

### Removed
- Legacy paths that are no longer relevant to modern applications

## [1.0.0] - 2010-2015
- Original http-enum.nse by Ange Gutek and Ron Bowes
```

4. Click **"Commit new file"**

**B. Create an INSTALLATION.md**

1. Click **"Add file"** → **"Create new file"**
2. Name it: `INSTALLATION.md`
3. Add this content:

```markdown
# Installation Guide

## Quick Installation

### Linux/macOS

```bash
# Download the script
wget https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Copy to Nmap scripts directory
sudo cp http-enum-modern.nse /usr/share/nmap/scripts/

# Update Nmap script database
sudo nmap --script-updatedb

# Verify installation
nmap --script-help http-enum-modern
```

### Windows

1. Download the script from this repository
2. Copy `http-enum-modern.nse` to:
   ```
   C:\Program Files (x86)\Nmap\scripts\
   ```
3. Open Command Prompt as Administrator and run:
   ```
   nmap --script-updatedb
   ```

## Alternative: Run Without Installation

```bash
# Download the script
wget https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Run directly
nmap --script ./http-enum-modern.nse -p 80,443 target.com
```

## Verify Installation

```bash
# Check if script is recognized
nmap --script-help http-enum-modern

# Run a test scan
nmap --script http-enum-modern -p 80 scanme.nmap.org
```

## Troubleshooting

### Script Not Found
- Verify the file is in the correct directory
- Run `nmap --script-updatedb` again
- Check file permissions (should be readable)

### Permission Denied
- Make sure you have sudo/admin privileges when copying to system directories
- Alternatively, run the script from your current directory

## Updates

To update the script:

```bash
# Re-download the latest version
wget -O /tmp/http-enum-modern.nse https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Replace the old version
sudo cp /tmp/http-enum-modern.nse /usr/share/nmap/scripts/

# Update database
sudo nmap --script-updatedb
```
```

4. **IMPORTANT**: Replace `YOUR-USERNAME` with your actual GitHub username
5. Click **"Commit new file"**

**C. Create a CONTRIBUTING.md**

1. Click **"Add file"** → **"Create new file"**
2. Name it: `CONTRIBUTING.md`
3. Add this content:

```markdown
# Contributing to http-enum-modern

Thank you for your interest in improving this Nmap script! Contributions are welcome and appreciated.

## How to Contribute

### Reporting Issues

If you find a bug or have a suggestion:

1. Check if the issue already exists in the [Issues](https://github.com/YOUR-USERNAME/http-enum-modern/issues) tab
2. If not, create a new issue with:
   - Clear title describing the problem/suggestion
   - Detailed description
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior

### Suggesting New Paths

Found a modern endpoint that should be included?

1. Open an issue or pull request
2. Include:
   - The path (e.g., `/api/v3/swagger.json`)
   - Description of what it reveals
   - Suggested risk level (CRITICAL/HIGH/MEDIUM/LOW/INFO)
   - Example of where you've seen it (technology/framework)

### Submitting Pull Requests

1. Fork the repository
2. Create a new branch: `git checkout -b feature/new-paths`
3. Make your changes
4. Test your changes thoroughly
5. Commit with clear message: `git commit -m "Add AWS Lambda metadata paths"`
6. Push to your fork: `git push origin feature/new-paths`
7. Open a Pull Request with description of changes

## Code Style

- Follow existing Lua conventions in the script
- Add comments for complex logic
- Keep path descriptions clear and concise
- Maintain risk categorization consistency

## Testing

Before submitting:

1. Test the script against various web applications
2. Verify no false positives are introduced
3. Ensure performance is acceptable
4. Check that output format remains consistent

## Questions?

Feel free to open an issue for any questions about contributing!

## Code of Conduct

- Be respectful and constructive
- Focus on the technical merits
- Help others learn and grow
- Use this tool responsibly and ethically
```

4. Replace `YOUR-USERNAME` with your GitHub username
5. Click **"Commit new file"**

### Step 6: Add Topics/Tags

1. On your repository main page, look for **"About"** section (right side)
2. Click the **gear icon** ⚙️
3. Add these topics (tags):
   - `nmap`
   - `nmap-script`
   - `security`
   - `penetration-testing`
   - `cybersecurity`
   - `reconnaissance`
   - `web-security`
   - `vulnerability-scanner`
   - `nse-script`
   - `infosec`

4. Click **"Save changes"**

### Step 7: Create a Release (Optional but Professional)

1. Click **"Releases"** (right sidebar)
2. Click **"Create a new release"**
3. Fill in:
   - **Tag version**: `v2.0.0`
   - **Release title**: `v2.0.0 - Modernized for 2026 Web Applications`
   - **Description**:
   ```markdown
   ## What's New in v2.0.0
   
   Complete rewrite of http-enum.nse for modern web application architectures.
   
   ### Major Features
   - 🎯 100+ modern web paths (vs ~30 in original)
   - 🚨 Risk-based categorization (CRITICAL/HIGH/MEDIUM/LOW/INFO)
   - 🔍 Technology fingerprinting
   - ☁️ Cloud-native service detection
   - 🔧 CI/CD artifact detection
   - 🌐 Modern API endpoint coverage
   
   ### Installation
   ```bash
   sudo cp http-enum-modern.nse /usr/share/nmap/scripts/
   sudo nmap --script-updatedb
   ```
   
   ### Quick Start
   ```bash
   nmap --script http-enum-modern -p 80,443 target.com
   ```
   
   See [README.md](README.md) for full documentation.
   ```

4. Click **"Publish release"**

---

## Option 2: Using Git Command Line (For Advanced Users)

### Step 1: Install Git

If not already installed:
- **Windows**: Download from https://git-scm.com
- **macOS**: `brew install git` or download from git-scm.com
- **Linux**: `sudo apt-get install git` (Ubuntu/Debian) or `sudo yum install git` (CentOS/RHEL)

### Step 2: Configure Git (First Time Only)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 3: Create Repository on GitHub

1. Go to GitHub.com → Click "+" → "New repository"
2. Name it `http-enum-modern`
3. **Do NOT** initialize with README (we'll push our own)
4. Click "Create repository"

### Step 4: Initialize Local Repository

```bash
# Create a directory for your project
mkdir http-enum-modern
cd http-enum-modern

# Initialize Git repository
git init

# Copy your files into this directory
cp /path/to/http-enum-modern.nse .
cp /path/to/README-http-enum-modern.md README.md

# Add all files
git add .

# Commit
git commit -m "Initial commit: Modernized HTTP enumeration script"
```

### Step 5: Connect to GitHub and Push

```bash
# Add GitHub repository as remote (replace YOUR-USERNAME)
git remote add origin https://github.com/YOUR-USERNAME/http-enum-modern.git

# Push to GitHub
git branch -M main
git push -u origin main
```

You'll be prompted for your GitHub username and password/token.

### Step 6: Add More Files

```bash
# Create and add new files
echo "# Changelog content here" > CHANGELOG.md
git add CHANGELOG.md
git commit -m "Add changelog"
git push
```

---

## After Upload: Promote Your Repository

### 1. Add to Your LinkedIn Article

In your LinkedIn article, add a link:

```
You can find the complete, production-ready script on GitHub:
https://github.com/YOUR-USERNAME/http-enum-modern

Feel free to use it, modify it, and contribute improvements!
```

### 2. Share on Social Media

**Twitter/X Example**:
```
🚀 Just released http-enum-modern for #Nmap!

A modernized HTTP enumeration script detecting 2026 web attack surfaces:
✅ 100+ modern paths
✅ API endpoints (GraphQL, OpenAPI)
✅ Cloud-native services
✅ CI/CD artifacts
✅ Risk categorization

GitHub: https://github.com/YOUR-USERNAME/http-enum-modern

#CyberSecurity #InfoSec #PenTesting
```

**LinkedIn Post Example**:
```
Excited to share my first contribution to the cybersecurity community! 🎉

I've created a modernized version of Nmap's http-enum script that detects modern web application attack surfaces that didn't exist when the original was written.

Key features:
• 100+ modern web paths
• Risk-based categorization
• Technology fingerprinting
• Cloud-native service detection
• CI/CD artifact detection

Check it out on GitHub and let me know what you think!
https://github.com/YOUR-USERNAME/http-enum-modern

Full story in my article: [link to your LinkedIn article]

#CyberSecurity #Nmap #OpenSource
```

### 3. Submit to Nmap Scripts Repository (Advanced)

You can submit your script to the official Nmap project:

1. Fork the Nmap repository: https://github.com/nmap/nmap
2. Add your script to the `scripts/` directory
3. Update `scripts/script.db`
4. Create a pull request
5. Wait for review from Nmap maintainers

### 4. Share in Security Communities

Post your repository link in:
- Reddit: r/netsec, r/cybersecurity, r/AskNetsec
- Discord: Various cybersecurity servers
- Slack: InfoSec community channels
- Forums: Null Byte, Hack Forums (use responsibly)

---

## Maintaining Your Repository

### Accept Contributions

When someone submits a pull request:

1. Review the changes
2. Test the modifications
3. Provide feedback if needed
4. Merge if acceptable: Click "Merge pull request"

### Respond to Issues

1. Check "Issues" tab regularly
2. Respond to bug reports and feature requests
3. Close resolved issues

### Update Documentation

Keep README updated as you add features or paths.

---

## Common Issues & Solutions

### Authentication Failed

**Problem**: Can't push to GitHub
**Solution**: 
1. Use a Personal Access Token instead of password
2. Go to GitHub Settings → Developer settings → Personal access tokens
3. Generate new token with "repo" permissions
4. Use token as password when prompted

### Large Files Warning

**Problem**: Git warns about large files
**Solution**: 
- Nmap scripts should be small text files
- If you have large test files, add them to `.gitignore`

### Merge Conflicts

**Problem**: Can't merge because of conflicts
**Solution**:
```bash
git pull origin main
# Resolve conflicts in files
git add .
git commit -m "Resolve merge conflicts"
git push
```

---

## Quick Reference: Git Commands

```bash
# Check status
git status

# Add files
git add filename.nse
git add .  # Add all files

# Commit changes
git commit -m "Description of changes"

# Push to GitHub
git push

# Pull latest changes
git pull

# Create new branch
git checkout -b feature-name

# Switch branches
git checkout main

# View commit history
git log
```

---

## Success Checklist

- [ ] Repository created on GitHub
- [ ] http-enum-modern.nse uploaded
- [ ] README.md with full documentation
- [ ] CHANGELOG.md added
- [ ] INSTALLATION.md added
- [ ] LICENSE file present (MIT recommended)
- [ ] Topics/tags added to repository
- [ ] Repository description filled in
- [ ] First release created (v2.0.0)
- [ ] Link shared in LinkedIn article
- [ ] Promoted on social media

---

## Need Help?

If you get stuck:

1. **GitHub Help**: https://docs.github.com
2. **Git Tutorial**: https://git-scm.com/docs/gittutorial
3. **GitHub Learning Lab**: https://lab.github.com/
4. **Ask in comments**: People in the security community are usually helpful!

---

Good luck with your first open-source contribution! 🚀

Remember: The security community thrives on sharing knowledge. Your contribution will help countless security professionals improve their reconnaissance capabilities.
