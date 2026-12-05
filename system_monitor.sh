#!/bin/bash
# Log file configuration

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/system_monitor.log"

mkdir -p "$LOG_DIR"

exec > >(tee -a "$LOG_FILE") 2>&1

echo ""
echo "Monitoring started at: $(date)"
# System Monitoring and Alerting Script

echo "=================================="
echo "      SYSTEM MONITORING TOOL"
echo "=================================="

echo ""
echo "Checking system information..."

echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"
echo ""
echo "========== DISK USAGE =========="

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is HIGH!"
else
    echo "Disk usage is NORMAL."
fi
echo ""
echo "========== MEMORY USAGE =========="

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -ge 80 ]; then
    echo "WARNING: Memory usage is HIGH!"
else
    echo "Memory usage is NORMAL."
fi
echo ""
echo "========== TOP CPU PROCESSES =========="

ps aux --sort=-%cpu | head -6

echo ""
echo "========== TOP MEMORY PROCESSES =========="

ps aux --sort=-%mem | head -6
