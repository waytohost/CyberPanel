#!/bin/bash
echo "Starting comprehensive cleanup process..."
echo "=========================================="

# ========================
# SYSTEM CLEANUP (RUNS FIRST)
# ========================
echo "=== SYSTEM CLEANUP ==="

echo "➤ Removing old coredumps..."
[ -d "/etc/coredumps" ] && ls -lt /etc/coredumps | tail -n +6 | awk '{print $9}' | xargs -I{} rm -f /etc/coredumps/{} 2>/dev/null
echo "✓ Coredumps cleanup completed"

echo "➤ Cleaning LiteSpeed logs..."
rm -f /usr/local/lsws/logs/*.log /usr/local/lsws/logs/*.log.* /usr/local/lsws/logs/*.gz /usr/local/lsws/logs/*.bak 2>/dev/null
echo "✓ LiteSpeed logs cleanup completed"

echo "➤ Removing old backups..."
[ -d "/backup" ] && ls -dt /backup/* | tail -n +3 | xargs -I{} rm -rf {} 2>/dev/null
echo "✓ Old backups cleanup completed"

echo "➤ Cleaning journal logs..."
journalctl --vacuum-time=1d 2>/dev/null
echo "✓ Journal logs cleanup completed"

# ========================
# WEBISTE DATA CLEANUP
# ========================
echo "=== WEBSITE DATA CLEANUP ==="

echo "➤ Removing old website backups..."
[ -d "/home/*/backup/*" ] && ls -dt /home/*/backup/* | tail -n +3 | xargs -I{} rm -rf {} 2>/dev/null
echo "✓ Old backups cleanup completed"

echo "➤ Removing .trash folders..."
find /home -maxdepth 2 -name ".trash" -type d -exec rm -rf {} \; 2>/dev/null
echo "✓ .trash folders cleanup completed"

echo "➤ Removing AI1WM backups..."
find /home/*/public_html/wp-content/ai1wm-backups -maxdepth 1 -name "*.wpress" -type f -exec rm -f {} \; 2>/dev/null
echo "✓ AI1WM backups cleanup completed"

echo "➤ Removing Updraft backups..."
find /home/*/public_html/wp-content/updraft -maxdepth 1 -name "*.zip" -type f -exec rm -f {} \; 2>/dev/null
echo "✓ Updraft backups cleanup completed"

echo "➤ Cleaning LiteSpeed JS cache..."
find /home/*/public_html/wp-content/litespeed/js -maxdepth 1 -type f -name '*.js' -exec rm -f {} \; 2>/dev/null
echo "✓ LiteSpeed JS cache cleanup completed"

echo "➤ Cleaning LiteSpeed CSS cache..."
find /home/*/public_html/wp-content/litespeed/css -maxdepth 1 -type f -name '*.css' -exec rm -f {} \; 2>/dev/null
echo "✓ LiteSpeed CSS cache cleanup completed"

echo "=========================================="
echo "Cleanup complete!"
