#!/bin/bash

REPORT="reports/health_report.txt"

{
echo "===== FILESYSTEM HEALTH REPORT ====="
echo
date
echo

echo "DISK USAGE"
df -h

echo
echo "INODE USAGE"
df -i

echo
echo "MOUNTS"
mount

echo
echo "LARGEST DIRECTORIES"
du -sh /* 2>/dev/null | sort -hr | head -20

} > "$REPORT"

echo "Report Generated: $REPORT"
