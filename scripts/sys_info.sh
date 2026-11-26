#!/bin/bash
# ==========================================================
# System Health & Info Monitor Script
# Author: danek-ceo-0586
# Description: Quick audit of system resources, uptime, and disk space.
# ==========================================================

clear
echo "=========================================================="
echo "               SYSTEM PERFORMANCE SUMMARY                 "
echo "=========================================================="
echo "Hostname:    $(hostname)"
echo "Current User: $(whoami)"
echo "Date & Time: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Uptime:      $(uptime -p)"
echo "----------------------------------------------------------"

echo ">>> CPU & LOAD AVERAGE:"
uptime | awk -F'load average:' '{ print "Load Average: " $2 }'

echo "----------------------------------------------------------"
echo ">>> RAM USAGE (in MB):"
free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3, $2, $3*100/$2 }'

echo "----------------------------------------------------------"
echo ">>> DISK USAGE (Root Partition):"
df -h / | awk 'NR==2{printf "Disk Usage:   %s/%s (%s)\n", $3, $2, $5}'

echo "----------------------------------------------------------"
echo ">>> TOP 3 MEMORY CONSUMING PROCESSES:"
ps aux --sort=-%mem | awk 'NR<=4 {print $1, $2, $3"%", $4"%", $11}' | head -n 4

echo "=========================================================="
echo "Status: Monitoring complete."
