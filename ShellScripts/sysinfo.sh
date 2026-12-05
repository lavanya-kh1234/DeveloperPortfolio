#!/bin/bash
# Author: Lavanya Khandelwal

echo "======================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Lavanya Khandelwal"
echo "Roll No: 2601010148"
echo "Date: $(date)"
echo "======================================"

echo "CPU Information:"
lscpu | grep "Model name:"
lscpu | grep "Core(s) per socket:"

echo ""
echo "Memory Information:"
free -h | awk '/^Mem:/ {print "Total Memory:", $2, "\nUsed Memory:", $3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps aux | head -1
ps aux | tail -n +2 | sort -k3,3nr | head -3

echo "======================================"
echo "Report generated successfully."
