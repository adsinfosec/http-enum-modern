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

**Note:** Replace `YOUR-USERNAME` with your actual GitHub username.

### Windows

1. **Download the script**
   - Go to: `https://github.com/YOUR-USERNAME/http-enum-modern`
   - Click on `http-enum-modern.nse`
   - Click "Raw" button
   - Right-click → Save As → Save to your Downloads folder

2. **Copy to Nmap directory**
   - Open File Explorer
   - Navigate to: `C:\Program Files (x86)\Nmap\scripts\`
   - Copy `http-enum-modern.nse` into this folder
   - You may need Administrator privileges

3. **Update script database**
   - Open Command Prompt as Administrator
   - Run:
     ```cmd
     nmap --script-updatedb
     ```

4. **Verify installation**
   ```cmd
   nmap --script-help http-enum-modern
   ```

### macOS (Alternative with Homebrew)

If you installed Nmap via Homebrew:

```bash
# Find Nmap scripts directory
brew --prefix nmap

# Copy script
sudo cp http-enum-modern.nse $(brew --prefix nmap)/share/nmap/scripts/

# Update database
nmap --script-updatedb
```

## Alternative: Run Without Installation

You can run the script directly without installing it system-wide:

### Option 1: Run from Downloaded File

```bash
# Download the script
wget https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Run directly
nmap --script ./http-enum-modern.nse -p 80,443 target.com
```

### Option 2: Run from Current Directory

```bash
# If you've cloned the repository
cd http-enum-modern
nmap --script ./http-enum-modern.nse -p 80,443 target.com
```

## Docker Installation

If you prefer using Docker:

```bash
# Pull Nmap Docker image
docker pull instrumentisto/nmap

# Download the script to current directory
wget https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Run with Docker
docker run --rm -v $(pwd):/scripts instrumentisto/nmap \
  --script /scripts/http-enum-modern.nse -p 80,443 target.com
```

## Verify Installation

After installation, verify the script is working:

```bash
# Check if script is recognized
nmap --script-help http-enum-modern

# You should see output like:
# http-enum-modern
# Categories: discovery intrusive vuln
# https://nmap.org/nsedoc/scripts/http-enum-modern.html
#   Modernized HTTP enumeration script for 2026+ web applications...
```

## Quick Test Scan

Test the script on a safe, authorized target:

```bash
# Test on Nmap's official test server (safe and authorized)
nmap --script http-enum-modern -p 80 scanme.nmap.org

# Test on your own local server
nmap --script http-enum-modern -p 80,443 localhost

# Test with verbose output
nmap --script http-enum-modern -p 80 target.com -v
```

## Updating the Script

To update to the latest version:

### Linux/macOS

```bash
# Download latest version
wget -O /tmp/http-enum-modern.nse https://raw.githubusercontent.com/YOUR-USERNAME/http-enum-modern/main/http-enum-modern.nse

# Backup old version (optional)
sudo cp /usr/share/nmap/scripts/http-enum-modern.nse /usr/share/nmap/scripts/http-enum-modern.nse.backup

# Replace with new version
sudo cp /tmp/http-enum-modern.nse /usr/share/nmap/scripts/

# Update database
sudo nmap --script-updatedb

# Verify update
nmap --script-help http-enum-modern
```

### Windows

1. Download the latest version from GitHub
2. Replace the old file in `C:\Program Files (x86)\Nmap\scripts\`
3. Run `nmap --script-updatedb` as Administrator

## Uninstallation

To remove the script:

### Linux/macOS

```bash
# Remove the script
sudo rm /usr/share/nmap/scripts/http-enum-modern.nse

# Update database
sudo nmap --script-updatedb
```

### Windows

1. Delete `http-enum-modern.nse` from `C:\Program Files (x86)\Nmap\scripts\`
2. Run `nmap --script-updatedb` as Administrator

## Troubleshooting

### "Script not found" Error

**Problem:** Nmap can't find the script

**Solutions:**
```bash
# 1. Verify file exists
ls /usr/share/nmap/scripts/http-enum-modern.nse

# 2. Check file permissions (should be readable)
chmod 644 /usr/share/nmap/scripts/http-enum-modern.nse

# 3. Update script database
sudo nmap --script-updatedb

# 4. Try running with full path
nmap --script /usr/share/nmap/scripts/http-enum-modern.nse -p 80 target.com
```

### "Permission Denied" Error

**Problem:** Can't copy to Nmap directory

**Solutions:**
```bash
# Use sudo (Linux/macOS)
sudo cp http-enum-modern.nse /usr/share/nmap/scripts/

# Or run as Administrator (Windows)
# Right-click Command Prompt → "Run as Administrator"
```

### Script Doesn't Show in `--script-help`

**Problem:** Script installed but not showing in help

**Solutions:**
```bash
# 1. Update database
sudo nmap --script-updatedb

# 2. Check if file is in correct directory
ls /usr/share/nmap/scripts/ | grep http-enum-modern

# 3. Verify Lua syntax
lua -c /usr/share/nmap/scripts/http-enum-modern.nse
```

### "No route to host" or Connection Errors

**Problem:** Can't reach target

**Solutions:**
```bash
# 1. Verify target is reachable
ping target.com

# 2. Check if web service is running
curl http://target.com

# 3. Check firewall settings
# Make sure your firewall allows outbound HTTP/HTTPS

# 4. Verify port is correct
nmap -p 80,443,8080,8443 target.com
```

### Script Runs but Finds Nothing

**Problem:** Script completes but reports no findings

**Possible reasons:**
1. Target has no exposed paths (good security!)
2. WAF is blocking requests
3. Basepath needs to be specified
4. All paths return 404

**Solutions:**
```bash
# 1. Enable verbose mode to see what's happening
nmap --script http-enum-modern -p 80 target.com -v

# 2. Try with script tracing (very verbose)
nmap --script http-enum-modern -p 80 target.com --script-trace

# 3. If app is in a subdirectory, specify basepath
nmap --script http-enum-modern --script-args http-enum-modern.basepath=/app/ -p 80 target.com

# 4. Check manually with curl
curl -I http://target.com/robots.txt
```

### Nmap Version Issues

**Problem:** Script requires features not in your Nmap version

**Solution:**
```bash
# Check Nmap version
nmap --version

# Should be 7.80 or higher
# Update Nmap if needed:

# Ubuntu/Debian
sudo apt-get update && sudo apt-get install nmap

# macOS
brew upgrade nmap

# Windows: Download latest from https://nmap.org/download.html
```

## Getting Help

If you encounter issues not covered here:

1. **Check the README**: https://github.com/YOUR-USERNAME/http-enum-modern/blob/main/README.md
2. **Search Issues**: https://github.com/YOUR-USERNAME/http-enum-modern/issues
3. **Ask a Question**: Open a new issue with your problem
4. **Community Support**: Ask in cybersecurity forums (mention you're using http-enum-modern)

## Security Notes

- Always ensure you have **authorization** before scanning
- Start with safe targets like `scanme.nmap.org` (officially authorized for testing)
- Be aware of **rate limiting** - some servers may block rapid requests
- Consider using **--max-rate** to limit request speed
- Review your organization's **security testing policy** before scanning internal systems

## Next Steps

After installation:

1. Read the [README.md](README.md) for full documentation
2. Review the [usage examples](README.md#usage)
3. Understand [risk categorization](README.md#output-format)
4. Check [CHANGELOG.md](CHANGELOG.md) for latest features
5. See [CONTRIBUTING.md](CONTRIBUTING.md) to help improve the script

---

**Installation successful? Start scanning!** 🚀

```bash
nmap --script http-enum-modern -p 80,443 target.com
```

Remember: Only scan systems you own or have explicit permission to test!
