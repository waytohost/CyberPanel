# CyberPanel Main VirtualHost Configuration Update

## Overview
This guide explains how to update the CyberPanel Main VirtualHost configuration using a script, back up the original configuration file, replace it with a new one, and restart the necessary services.

## Prerequisites

### Check for Errors First
```bash
/usr/local/lsws/bin/openlitespeed -t
```

## Quick Update Script

### Download & Execute Script
```bash
wget -qO- https://panelwebhosting.org/script/cyberpanel/cpvh.sh | bash
```

**What this does:**
- 📥 Downloads the update script
- ⚡ Executes it immediately
- 🖥️ Prepares the server with the latest VirtualHost template

## Manual Update Process

### Step 1: Backup Existing Configuration
```bash
mv /usr/local/lsws/conf/httpd_config.conf /usr/local/lsws/conf/httpd_config.conf_og
```

**Purpose:**
- 💾 Saves original config as `httpd_config.conf_og`
- 🛡️ Ensures safe rollback if needed

### Step 2: Replace with New Configuration
```bash
mv /usr/local/lsws/conf/httpd_config_new.conf /usr/local/lsws/conf/httpd_config.conf
```

**Requirements:**
- 🔄 Moves new config into place
- ✨ Replaces old configuration
- ✅ Ensure `httpd_config_new.conf` exists before proceeding

### Step 3: Restart Web Server
```bash
systemctl restart lshttpd.service || systemctl restart lsws
```

**Fallback mechanism:**
- 🔁 Restarts `lshttpd.service` first
- ⚠️ Falls back to `lsws` if first command fails
- ✅ Applies the new configuration

## Verification & Troubleshooting

### Verify Configuration
```bash
# Check if website loads properly
curl -I your-domain.com
```

### Rollback Procedure
If issues occur after update:

```bash
# Restore backup configuration
mv /usr/local/lsws/conf/httpd_config.conf_og /usr/local/lsws/conf/httpd_config.conf

# Restart web server to apply rollback
systemctl restart lshttpd.service || systemctl restart lsws
```

## Summary

### Benefits
- 💾 Backup in place before any changes
- 🔁 Automatic service restart
- ⚡ Safe, minimal downtime update
- 🛡️ Rollback capability ensures service continuity

### File Locations
- **Current config:** `/usr/local/lsws/conf/httpd_config.conf`
- **Backup config:** `/usr/local/lsws/conf/httpd_config.conf_og`
- **New config:** `/usr/local/lsws/conf/httpd_config_new.conf`

## Important Notes
- Always verify the new configuration file exists before replacing the current one
- Test configuration syntax before applying changes
- Monitor services after restart to ensure proper functionality
- Keep backups for at least 24 hours after successful update
