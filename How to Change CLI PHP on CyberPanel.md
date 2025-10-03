# Changing CLI PHP Version on CyberPanel

## Overview
CyberPanel installs LiteSpeed PHP from official repositories. This guide explains how to check, change, and manage PHP CLI versions for command-line operations.

## Default PHP Installation Paths

### PHP Binary Locations
CyberPanel installs PHP versions in the following directory structure:
```
/usr/local/lsws/lsphpXX/
```

### Specific Version Paths
| PHP Version | Binary Path |
|-------------|-------------|
| PHP 8.4 | `/usr/local/lsws/lsphp84/bin/php` |
| PHP 8.3 | `/usr/local/lsws/lsphp83/bin/php` |
| PHP 8.2 | `/usr/local/lsws/lsphp82/bin/php` |
| PHP 8.1 | `/usr/local/lsws/lsphp81/bin/php` |
| PHP 8.0 | `/usr/local/lsws/lsphp80/bin/php` |
| PHP 7.4 | `/usr/local/lsws/lsphp74/bin/php` |
| PHP 7.3 | `/usr/local/lsws/lsphp73/bin/php` |
| PHP 7.2 | `/usr/local/lsws/lsphp72/bin/php` |
| PHP 7.1 | `/usr/local/lsws/lsphp71/bin/php` |

## Checking Current PHP Version

### Check Global CLI Version
```bash
php -v
```

### Check All Available PHP Versions
```bash
# List all installed PHP versions
ls -la /usr/local/lsws/ | grep lsphp

# Check specific version
/usr/local/lsws/lsphp84/bin/php -v
/usr/local/lsws/lsphp83/bin/php -v
/usr/local/lsws/lsphp82/bin/php -v
/usr/local/lsws/lsphp81/bin/php -v
/usr/local/lsws/lsphp74/bin/php -v
```

## Changing Default PHP CLI Version

### How It Works
CyberPanel uses a symbolic link at `/usr/bin/php` to determine the default CLI PHP version.

### Change to PHP 8.4
```bash
ln -sfn /usr/local/lsws/lsphp84/bin/php /usr/bin/php
```

### Change to PHP 8.3
```bash
ln -sfn /usr/local/lsws/lsphp83/bin/php /usr/bin/php
```

### Change to PHP 8.2
```bash
ln -sfn /usr/local/lsws/lsphp82/bin/php /usr/bin/php
```

### Change to PHP 8.1
```bash
ln -sfn /usr/local/lsws/lsphp81/bin/php /usr/bin/php
```

### Change to PHP 8.0
```bash
ln -sfn /usr/local/lsws/lsphp80/bin/php /usr/bin/php
```

### Change to PHP 7.4
```bash
ln -sfn /usr/local/lsws/lsphp74/bin/php /usr/bin/php
```

### Verify the Change
```bash
php -v
which php
```

## Advanced PHP Management

### Create Custom Aliases (Optional)
Add to `~/.bashrc` or `/etc/bash.bashrc`:

```bash
# PHP version aliases
alias php84='/usr/local/lsws/lsphp84/bin/php'
alias php83='/usr/local/lsws/lsphp83/bin/php'
alias php82='/usr/local/lsws/lsphp82/bin/php'
alias php81='/usr/local/lsws/lsphp81/bin/php'
alias php74='/usr/local/lsws/lsphp74/bin/php'

# Composer with specific PHP versions
alias composer84='/usr/local/lsws/lsphp84/bin/php /usr/local/bin/composer'
alias composer83='/usr/local/lsws/lsphp83/bin/php /usr/local/bin/composer'
alias composer82='/usr/local/lsws/lsphp82/bin/php /usr/local/bin/composer'
```

Reload aliases:
```bash
source ~/.bashrc
```

### Check PHP Extensions
```bash
# Check extensions for specific version
/usr/local/lsws/lsphp84/bin/php -m
/usr/local/lsws/lsphp83/bin/php -m
/usr/local/lsws/lsphp82/bin/php -m
```

### PHP Configuration Files
Each PHP version has its own configuration:
```bash
# PHP 8.4 config
/usr/local/lsws/lsphp84/etc/php/8.4/litespeed/php.ini

# PHP 8.3 config
/usr/local/lsws/lsphp83/etc/php/8.3/litespeed/php.ini

# PHP 8.2 config
/usr/local/lsws/lsphp82/etc/php/8.2/litespeed/php.ini

# PHP 8.1 config
/usr/local/lsws/lsphp81/etc/php/8.1/litespeed/php.ini
```

## Troubleshooting

### Verify Symbolic Link
```bash
ls -la /usr/bin/php
```

### Check PHP Binary Permissions
```bash
ls -la /usr/local/lsws/lsphp*/bin/php
```

### Test PHP Execution
```bash
# Test with simple script
echo "<?php phpinfo(); ?>" | php
```

### Common Issues and Solutions

1. **Command not found:**
   ```bash
   # Check if PHP is installed
   ls /usr/local/lsws/lsphp*
   ```

2. **Permission denied:**
   ```bash
   # Fix permissions (if needed)
   chmod +x /usr/local/lsws/lsphp*/bin/php
   ```

3. **Wrong version after change:**
   ```bash
   # Clear command cache
   hash -r
   php -v
   ```

## Best Practices

### For Development
- Use the global PHP version that matches your primary project
- Create aliases for frequently used versions
- Test scripts with multiple PHP versions

### For Production
- Set global PHP to your most common version
- Regularly update PHP versions for security

### For Multiple Applications
- Use application-specific PHP paths
- Configure web applications through CyberPanel panel
- Keep CLI PHP version aligned with your main application

## Summary

### Quick Reference
| Task | Command |
|------|---------|
| Check current version | `php -v` |
| Switch to PHP 8.4 | `ln -sfn /usr/local/lsws/lsphp84/bin/php /usr/bin/php` |
| Switch to PHP 8.3 | `ln -sfn /usr/local/lsws/lsphp83/bin/php /usr/bin/php` |
| Switch to PHP 8.2 | `ln -sfn /usr/local/lsws/lsphp82/bin/php /usr/bin/php` |
| Switch to PHP 8.1 | `ln -sfn /usr/local/lsws/lsphp81/bin/php /usr/bin/php` |
| Switch to PHP 7.4 | `ln -sfn /usr/local/lsws/lsphp74/bin/php /usr/bin/php` |

### Key Points
- ✅ Always verify changes with `php -v`
- ✅ Test applications after PHP version changes
- ✅ Keep backups before major version updates

This approach ensures compatibility and flexibility for all your PHP applications on CyberPanel. 🚀
