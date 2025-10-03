# CyberPanel vHosts Configuration Update

## Overview
This guide explains how to back up and update the CyberPanel vHosts configuration using a script, replace the old configuration, and restart the necessary services to apply the changes.

## Prerequisites
- Ensure you have root or sudo access
- Verify CyberPanel is running properly
- Check disk space for backup requirements

## Update Procedure

### Step 1: Backup Existing vHosts Folder
```bash
cp -prf /usr/local/lsws/conf/vhosts /usr/local/lsws/conf/vhosts_bk
```

**What this does:**
- 📁 Creates a complete backup of the `vhosts` directory
- 🔄 Preserves file permissions and attributes (`-prf` flags)
- 🛡️ Ensures safe rollback capability

### Step 2: Download and Execute vHosts Update Script
```bash
wget -qO- https://panelwebhosting.org/script/cyberpanel/cp-vhost.sh | bash
```

**Script functionality:**
- 🌐 Fetches the latest vHosts update script
- ⚡ Executes immediately with bash
- 🔄 Generates or updates vHosts configurations for all domains

### Step 3: Restart Web Server
```bash
systemctl restart lshttpd.service || systemctl restart lsws
```

**Service restart with fallback:**
- 🔁 Attempts to restart `lshttpd.service` first
- ⚠️ Falls back to `lsws` service if first attempt fails
- ✅ Applies new vHosts configurations

## Verification

### Check Website Functionality
```bash
# Test website loading
curl -I your-domain.com

# Check service status
systemctl status lshttpd.service
```

### Verify vHosts Configuration
```bash
# Check if new vHosts are loaded
ls -la /usr/local/lsws/conf/vhosts/

# Verify configuration syntax
/usr/local/lsws/bin/lswsctrl fullstatus
```

## Rollback Procedure

If issues occur after update:

### Restore Backup Configuration
```bash
# Remove problematic vHosts
rm -rf /usr/local/lsws/conf/vhosts

# Restore from backup
mv /usr/local/lsws/conf/vhosts_bk /usr/local/lsws/conf/vhosts
```

### Restart Services
```bash
systemctl restart lshttpd.service || systemctl restart lsws
```

## File Structure

```
/usr/local/lsws/conf/
├── vhosts/                 # Current vHosts configurations
├── vhosts_bk/              # Backup directory (created)
│   ├── Domain1/
│   ├── Domain2/
│   └── ...
└── httpd_config.conf       # Main configuration file
```

## Troubleshooting

### Common Issues
1. **Script download fails:**
   ```bash
   # Check internet connectivity
   ping panelwebhosting.org
   
   # Alternative download method
   curl -o cp-vhost.sh https://panelwebhosting.org/script/cyberpanel/cp-vhost.sh
   chmod +x cp-vhost.sh
   ./cp-vhost.sh
   ```

2. **Service restart fails:**
   ```bash
   # Check service status
   systemctl status lshttpd
   systemctl status lsws
   
   # Manual restart attempt
   /usr/local/lsws/bin/lswsctrl restart
   ```

3. **Configuration errors:**
   ```bash
   # Test configuration
   /usr/local/lsws/bin/openlitespeed -t
   
   # Check error logs
   tail -f /usr/local/lsws/logs/error.log
   ```

## Maintenance

### Cleanup Old Backups
```bash
# Remove backups older than 7 days (optional)
find /usr/local/lsws/conf/ -name "vhosts_bk*" -type d -mtime +7 -exec rm -rf {} \;
```

### Monitor Resources
```bash
# Check disk space after backup
df -h /usr/local/lsws/conf/

# Verify backup integrity
diff -qr /usr/local/lsws/conf/vhosts /usr/local/lsws/conf/vhosts_bk
```

## Conclusion

### Benefits
- ✅ Safe update process with complete backup
- 🔄 Automated configuration generation
- 🛡️ Reliable rollback mechanism
- ⚡ Minimal service disruption

### Best Practices
- Always backup before making changes
- Verify service status after updates
- Monitor websites post-update
- Keep backups until confirmed stable

### Next Steps
- Monitor website performance
- Check SSL certificates if applicable
- Verify domain-specific configurations
- Update documentation if configuration changes are significant
