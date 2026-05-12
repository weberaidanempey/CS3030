#! /bin/bash
# system_info.sh - Display basic system information

echo "======================================================="
echo "			System Information Report		"
echo "======================================================="
echo ""
echo "Hostname: $(hostname)"
echo "operating System: $(uname -s)"
echo "Kernel Version: $(uname -r)"
echo "Current User: $USER"
echo "Current Date: $(date)"
echo "Uptime: $(uptime -p)"
echo "Disk Usage:"
df -h / | tail -1 | awk '{print " Root: " $5 " Used of " $2}'
echo "Memory Usage:"
free -h | grep Mem | awk '{print " RAM: " $3 " Used of " $2}'

echo "================-End of Report-============================"
