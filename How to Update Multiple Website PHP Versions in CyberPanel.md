# How to Update Multiple Website PHP Versions in CyberPanel

## 📖 Introduction
CyberPanel is a powerful web hosting control panel powered by OpenLiteSpeed. Each website (virtual host or "vHost") in CyberPanel has its own configuration file that specifies which version of PHP it uses.

When new PHP versions are installed, CyberPanel does not automatically update vHost configurations. If your sites are still using older PHP versions, you'll need to manually update these configurations to point to newer PHP versions.

This guide explains how to update the PHP path for all virtual hosts using command-line tools and includes backup and rollback instructions for safety.

## 🛠️ Step-by-Step Guide

### 🔍 Identify vHosts Using Old PHP Versions
Before making any changes, identify which vHost config files are using outdated PHP versions:

```bash
# Check for PHP 7.3
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp73

# Check for PHP 7.4
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp74

# Check for PHP 8.0
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp80

# Check for PHP 8.1
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp81

# Check for PHP 8.2
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp82

# Check for PHP 8.3
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp83
```

**✅ What This Does:**
- Scans all virtual host configuration files (`vhost.conf`) under `/usr/local/lsws/conf/vhosts/`
- Looks for entries specifying paths to older PHP versions
- Helps identify which sites need updating

### 🗃️ Backup Virtual Host Configurations
Before modifying anything, create a backup of all vHost configuration files:

```bash
cp -prf /usr/local/lsws/conf/vhosts/ /usr/local/lsws/conf/vhosts_bk
```

**✅ What This Does:**
- Creates a full backup of all vHost configuration directories and files
- Preserves file permissions and attributes
- Provides easy restoration if anything goes wrong during the update

### ✏️ Update PHP Paths in vHost Files

#### Update to PHP 8.4
```bash
# Replace PHP 7.3 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp73/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 7.4 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.0 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp80/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.1 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp81/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.2 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp82/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.3 path with PHP 8.4 path
sed -i 's|/usr/local/lsws/lsphp83/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf
```

#### Update to PHP 8.3
```bash
# Replace PHP 7.3 path with PHP 8.3 path
sed -i 's|/usr/local/lsws/lsphp73/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 7.4 path with PHP 8.3 path
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.0 path with PHP 8.3 path
sed -i 's|/usr/local/lsws/lsphp80/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.1 path with PHP 8.3 path
sed -i 's|/usr/local/lsws/lsphp81/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.2 path with PHP 8.3 path
sed -i 's|/usr/local/lsws/lsphp82/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf
```

#### Update to PHP 8.2
```bash
# Replace PHP 7.3 path with PHP 8.2 path
sed -i 's|/usr/local/lsws/lsphp73/bin/lsphp|/usr/local/lsws/lsphp82/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 7.4 path with PHP 8.2 path
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp82/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.0 path with PHP 8.2 path
sed -i 's|/usr/local/lsws/lsphp80/bin/lsphp|/usr/local/lsws/lsphp82/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.1 path with PHP 8.2 path
sed -i 's|/usr/local/lsws/lsphp81/bin/lsphp|/usr/local/lsws/lsphp82/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf
```

#### Update to PHP 8.1
```bash
# Replace PHP 7.3 path with PHP 8.1 path
sed -i 's|/usr/local/lsws/lsphp73/bin/lsphp|/usr/local/lsws/lsphp81/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 7.4 path with PHP 8.1 path
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp81/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf

# Replace PHP 8.0 path with PHP 8.1 path
sed -i 's|/usr/local/lsws/lsphp80/bin/lsphp|/usr/local/lsws/lsphp81/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf
```

**✅ What This Does:**
- Uses `sed` to search and replace old PHP binary paths with new PHP binary paths
- Updates all `vhost.conf` files to use the specified PHP version
- Ensures all websites use the target PHP version

### 🔁 Restart OpenLiteSpeed to Apply Changes
Restart the OpenLiteSpeed service to load the updated configuration files:

```bash
systemctl restart lsws
```

**✅ What This Does:**
- Applies the configuration changes
- Loads the new PHP handlers for all virtual hosts
- Without restarting, the web server continues using old settings

### ✅ Verify the Changes
Run these commands to confirm that all virtual hosts are now pointing to the target PHP version:

```bash
# Verify PHP 8.4
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp84

# Verify PHP 8.3
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp83

# Verify PHP 8.2
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp82

# Verify PHP 8.1
grep -r path /usr/local/lsws/conf/vhosts/*/vhost.conf | grep lsphp81
```

**Optional Verification:**
Create a `phpinfo.php` file in your site's root with the following content:
```php
<?php phpinfo();
```

Access the file in your browser to confirm the active PHP version.

## 🔄 Rollback Instructions (If Needed)
If you experience issues after the upgrade, you can easily restore your previous settings:

```bash
# Restore from backup
cp -prf /usr/local/lsws/conf/vhosts_bk/* /usr/local/lsws/conf/vhosts/

# Restart web server
systemctl restart lsws
```

## 📝 Additional Notes

### Check PHP Version Installation
Before updating, ensure the target PHP version is installed:

```bash
# Check available PHP versions
ls -la /usr/local/lsws/ | grep lsphp

# Check if specific PHP version exists
ls /usr/local/lsws/lsphp84/bin/php 2>/dev/null && echo "PHP 8.4 is installed"
ls /usr/local/lsws/lsphp83/bin/php 2>/dev/null && echo "PHP 8.3 is installed"
ls /usr/local/lsws/lsphp82/bin/php 2>/dev/null && echo "PHP 8.2 is installed"
```

### Install New PHP Versions
If PHP 8.3 or 8.4 is not installed, you can install them via CyberPanel:

1. **Via CyberPanel Web Interface:**
   - Log into CyberPanel
   - Go to `Manage PHP` 
   - Install the desired PHP version

2. **Via Command Line:**
   ```bash
   # Install PHP 8.3
   sh <(curl https://raw.githubusercontent.com/usmannasir/cyberpanel/stable/scripts/install_php_8.3.sh || wget -O - https://raw.githubusercontent.com/usmannasir/cyberpanel/stable/scripts/install_php_8.3.sh)
   
   # Install PHP 8.4
   sh <(curl https://raw.githubusercontent.com/usmannasir/cyberpanel/stable/scripts/install_php_8.4.sh || wget -O - https://raw.githubusercontent.com/usmannasir/cyberpanel/stable/scripts/install_php_8.4.sh)
   ```

### Application Compatibility
- Ensure your applications are compatible with the target PHP version before switching
- Test critical functionality after the update
- Check for deprecated functions or syntax changes
- Review PHP compatibility for popular CMS platforms:
  - WordPress: PHP 8.3+ compatible
  - Joomla: PHP 8.1+ compatible  
  - Drupal: PHP 8.1+ compatible

### Selective Updates
To update specific domains only, modify individual vHost files:

```bash
# Update specific domain to PHP 8.4
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/yourdomain.com/vhost.conf

# Update specific domain to PHP 8.3
sed -i 's|/usr/local/lsws/lsphp74/bin/lsphp|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/yourdomain.com/vhost.conf
```

### CLI PHP vs Web PHP
- This process only updates the web server PHP version
- Command-line (CLI) PHP version remains unchanged
- Use separate methods to update CLI PHP version if needed

## 🎯 Summary

### Quick Commands Reference
| Target PHP | Command Pattern |
|------------|----------------|
| PHP 8.4 | `sed -i 's|/old/php/path|/usr/local/lsws/lsphp84/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf` |
| PHP 8.3 | `sed -i 's|/old/php/path|/usr/local/lsws/lsphp83/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf` |
| PHP 8.2 | `sed -i 's|/old/php/path|/usr/local/lsws/lsphp82/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf` |
| PHP 8.1 | `sed -i 's|/old/php/path|/usr/local/lsws/lsphp81/bin/lsphp|g' /usr/local/lsws/conf/vhosts/*/vhost.conf` |

### PHP Version Support Matrix
| PHP Version | Status | End of Life |
|-------------|--------|-------------|
| PHP 8.4 | Latest | Nov 2026 |
| PHP 8.3 | Active | Nov 2025 |
| PHP 8.2 | Security | Dec 2025 |
| PHP 8.1 | Security | Nov 2024 |
| PHP 8.0 | EOL | Nov 2023 |
| PHP 7.4 | EOL | Nov 2022 |

### Best Practices
- ✅ Always backup before making changes
- ✅ Verify PHP version compatibility with your applications
- ✅ Test websites thoroughly after updates
- ✅ Monitor for errors post-update using error logs
- ✅ Keep backups until confirmed stable for at least 24 hours
- ✅ Update one version at a time (e.g., 7.4 → 8.1 → 8.2 → 8.3 → 8.4)

This method ensures safe and efficient PHP version updates across all your CyberPanel websites. 🚀
