#! /bin/bash
# shell_environment_demo.sh

echo "=== Shell Environment Demo ==="
echo ""

echo "Current Shell: $SHELL"
echo "User: $USER"
echo "Home Directory: $HOME"
echo "Current Directory: $PWD"
echo ""

echo "== PATH Directories ==="
echo "$PATH | tr ':' '\n' | nl"
echo ""

echo "=== Files in Current Directory ==="
ls -lh
echo ""

echo "=== Disk Usage ==="
df -h / | tail -1
echo ""

echo "=== Recent Log Entries ==="
if [ -f /var/log/syslog ]; then
	sudo tail -5 /var/log/syslog 2>/dev/null || echo "Cannot read syslog"
else
	echo "Syslog not available on this system"
fi
