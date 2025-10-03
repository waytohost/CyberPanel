# CyberPanel Server Cleanup: Logs, Dumps, Backups

## 🧹 CyberPanel Server Cleanup: Logs, Dumps, Backups in One Shot

### 📘 Introduction
This guide is your go-to reference for keeping a CyberPanel + OpenLiteSpeed Linux server lean, fast, and clean. Over time, logs, backups, and core dumps pile up — wasting space, slowing down services, or even crashing the server.

Use these commands and tips to clean:

🔧 Web server logs
💥 Crash/core dumps
📦 Backups
📑 System journal logs

---

## 📂 Web Server Logs Cleanup (`/usr/local/lsws/logs`)

### 📍 Location:
```bash
/usr/local/lsws/logs/
```

### 🧾 Files:
- `access.log`, `error.log`, `stderr.log`
- `.log.*`, `.gz`, `.bak` (rotated logs)

### 🧹 Clean all logs:
```bash
rm -f /usr/local/lsws/logs/*.{log,log.*,gz,bak}
```

---

## 💥 Core Dump Cleanup (`/etc/coredumps`)

### 📍 Location:
```bash
/etc/coredumps/
```

### 🧠 What are they?
Core dumps are memory snapshots saved when an app crashes. Useful for debugging but take up huge space.

### 🧹 Keep only the latest 5 dumps:
```bash
ls -lt /etc/coredumps | tail -n +6 | awk '{print $9}' | xargs -I{} rm -f /etc/coredumps/{}
```

### 🛑 Disable dumps (recommended):
```bash
echo 'kernel.core_pattern=|/bin/false' >> /etc/sysctl.conf
sysctl -p
echo '* hard core 0' >> /etc/security/limits.conf
```

---

## 📦 Backup Folder Cleanup (`/backup`)

### 📍 Location:
```bash
/backup
```

### 🗃️ What's inside?
CyberPanel stores scheduled and manual backups here — easily fills disk space.

### 🧹 Keep only the 2 most recent backups:
```bash
ls -dt /backup/* | tail -n +3 | xargs -I{} rm -rf {}
```

---

## 🗂️ Systemd Journal Cleanup

### 📍 Location:
```bash
/var/log/journal/
```

### 🧠 What is it?
System log storage managed by systemd. It can quietly consume multiple gigabytes.

### 🧹 Delete logs older than 1 day:
```bash
journalctl --vacuum-time=1d
```

---

## ⚙️ Full Cleanup (One-Line Command)

### 💡 Run this to clean everything in one go:
```bash
ls -lt /etc/coredumps | tail -n +6 | awk '{print $9}' | xargs -I{} rm -f /etc/coredumps/{} && rm -f /usr/local/lsws/logs/*.{log,log.*,gz,bak} && ls -dt /backup/* | tail -n +3 | xargs -I{} rm -rf {} && journalctl --vacuum-time=1d
```

### 🚀 Or use the automated script:
```bash
wget -qO- https://panelwebhosting.org/script/cyberpanel/cleanup_script.sh | bash && history -c && history -w | clear | df -Th
```

---

## ✅ Summary

### 🎯 Quick Commands Reference:
| Cleanup Type | Command |
|-------------|---------|
| **Web Logs** | `rm -f /usr/local/lsws/logs/*.{log,log.*,gz,bak}` |
| **Core Dumps** | `ls -lt /etc/coredumps \| tail -n +6 \| awk '{print $9}' \| xargs -I{} rm -f /etc/coredumps/{}` |
| **Backups** | `ls -dt /backup/* \| tail -n +3 \| xargs -I{} rm -rf {}` |
| **Journal** | `journalctl --vacuum-time=1d` |
| **All-in-One** | Use the one-line command above |

### 💡 Pro Tips:
- Run cleanup regularly to prevent disk space issues
- Monitor disk usage with `df -h`
- Consider setting up cron jobs for automated cleanup
- Always test backups before deleting old ones

This cleanup approach ensures your CyberPanel server remains optimized and performs at its best! 🚀
