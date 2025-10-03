# CyberPanel / OpenLiteSpeed: Clean LSPHP Session Files

## 🧹 CyberPanel / OpenLiteSpeed: Clean LSPHP Session Files

### 📌 Introduction
Over time, PHP session files accumulate in `/var/lib/lsphp/session/` for each installed PHP version. These leftover session files can consume disk space, slow down your server, or cause session-related issues. Cleaning them regularly ensures better performance, frees disk space, and keeps your server tidy. This guide shows how to safely remove session files for each LSPHP version installed on CyberPanel/OpenLiteSpeed.

---

## 🛠 LSPHP Session Cleaning Commands

### 🛠 LSPHP 7.2
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp72/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp72/
```

### 🛠 LSPHP 7.3
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp73/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp73/
```

### 🛠 LSPHP 7.4
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp74/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp74/
```

### 🛠 LSPHP 8.0
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp80/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp80/
```

### 🛠 LSPHP 8.1
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp81/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp81/
```

### 🛠 LSPHP 8.2
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp82/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp82/
```

### 🛠 LSPHP 8.3
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp83/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp83/
```

### 🆕 LSPHP 8.4
**Remove session files:**
```bash
find /var/lib/lsphp/session/lsphp84/ -type f -exec rm -fv {} \;
```

**Verify:**
```bash
ls -l /var/lib/lsphp/session/lsphp84/
```

---

## ⚡ Single Command to Clear All LSPHP Sessions

### 🔄 Loop Through All Versions:
```bash
for ver in 72 73 74 80 81 82 83 84; do
    find /var/lib/lsphp/session/lsphp$ver/ -type f -exec rm -fv {} \;
done
```

This loops through all installed LSPHP versions and removes all session files at once.

### 🔍 Check Session Directory First:
```bash
# See which PHP versions have session directories
ls -la /var/lib/lsphp/session/
```

### 🧹 Safe Cleanup with Verification:
```bash
# Check disk usage before cleanup
du -sh /var/lib/lsphp/session/*

# Clean all sessions
for ver in 72 73 74 80 81 82 83 84; do
    if [ -d "/var/lib/lsphp/session/lsphp$ver/" ]; then
        echo "Cleaning PHP $ver sessions..."
        find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" -exec rm -fv {} \;
    fi
done

# Check disk usage after cleanup
du -sh /var/lib/lsphp/session/*
```

---

## 🎯 Advanced Session Management

### ⏰ Delete Sessions Older Than 1 Hour:
```bash
for ver in 74 80 81 82 83 84; do
    find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" -mmin +60 -exec rm -fv {} \;
done
```

### 📊 Count Sessions Before/After Cleanup:
```bash
echo "Sessions before cleanup:"
for ver in 74 80 81 82 83 84; do
    count=$(find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" 2>/dev/null | wc -l)
    echo "PHP $ver: $count sessions"
done

# Perform cleanup
for ver in 74 80 81 82 83 84; do
    find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" -exec rm -f {} \;
done

echo "Sessions after cleanup:"
for ver in 74 80 81 82 83 84; do
    count=$(find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" 2>/dev/null | wc -l)
    echo "PHP $ver: $count sessions"
done
```

---

## 🔧 Automated Cleanup Script

### 📜 Create Persistent Cleanup Script:
```bash
#!/bin/bash
# save as /usr/local/bin/clean-php-sessions.sh

echo "🧹 Starting PHP Session Cleanup..."

# Check disk usage before
echo "📊 Disk usage before cleanup:"
du -sh /var/lib/lsphp/session/ 2>/dev/null || echo "No session directory found"

# Clean sessions for all PHP versions
for ver in 72 73 74 80 81 82 83 84; do
    if [ -d "/var/lib/lsphp/session/lsphp$ver/" ]; then
        session_count=$(find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" 2>/dev/null | wc -l)
        if [ $session_count -gt 0 ]; then
            echo "🗑️  Cleaning $session_count sessions for PHP $ver..."
            find /var/lib/lsphp/session/lsphp$ver/ -type f -name "sess_*" -exec rm -f {} \;
        fi
    fi
done

# Check disk usage after
echo "📊 Disk usage after cleanup:"
du -sh /var/lib/lsphp/session/ 2>/dev/null || echo "No session directory found"

echo "✅ PHP Session cleanup completed!"
```

**Make it executable:**
```bash
chmod +x /usr/local/bin/clean-php-sessions.sh
```

---

## ⚡ Quick One-Liners

### 🚀 Complete Session Cleanup:
```bash
# One-liner to clean all PHP sessions
for v in 72 73 74 80 81 82 83 84; do find /var/lib/lsphp/session/lsphp$v/ -type f -name "sess_*" -delete 2>/dev/null; done
```

### 📈 Check Session Statistics:
```bash
# Show session counts for all PHP versions
for v in 72 73 74 80 81 82 83 84; do 
    count=$(find /var/lib/lsphp/session/lsphp$v/ -type f -name "sess_*" 2>/dev/null | wc -l)
    [ $count -gt 0 ] && echo "PHP $v: $count sessions"
done
```

---

## 🛡️ Safety Notes

### ✅ Best Practices:
- Always verify the session directory exists before cleaning
- Consider keeping recent sessions (less than 1 hour old) for active users
- Monitor session directory size regularly
- Set up automated cleanup via cron for maintenance

### ⚠️ Important:
- Only delete session files (`sess_*`) - avoid deleting the directory itself
- Active user sessions will be logged out when their session files are deleted
- Test cleanup scripts in a staging environment first

### 🔧 Cron Job for Automated Cleanup:
```bash
# Add to crontab (crontab -e)
# Clean PHP sessions daily at 3 AM
0 3 * * * /usr/local/bin/clean-php-sessions.sh

# Clean PHP sessions every hour (for high-traffic sites)
0 * * * * for v in 74 80 81 82 83 84; do find /var/lib/lsphp/session/lsphp$v/ -type f -name "sess_*" -mmin +60 -delete 2>/dev/null; done
```

This comprehensive session cleanup guide ensures your CyberPanel server maintains optimal performance by regularly clearing accumulated PHP session files! 🚀
