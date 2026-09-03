#!/bin/bash

echo "===== Health Check ====="

echo "Date: $(date)"

echo
echo "CPU Load:"
uptime

echo
echo "Memory:"
free -h

echo
echo "Disk:"
df -h /
