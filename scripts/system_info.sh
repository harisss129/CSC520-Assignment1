#!/bin/bash

echo "Welcome, Muhd Haris"

echo "Date & Time:"
date

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "Top 5 Processes:"
ps -eo pid,cmd,%cpu --sort=-%cpu | head -6

LOGFILE=~/linux_assignment/logs/system_log_$(date +%Y%m%d).log

echo "Saving output to $LOGFILE"
{
echo "===== SYSTEM INFO ====="
date
df -h
free -h
ps -eo pid,cmd,%cpu --sort=-%cpu | head -6
} > $LOGFILE
