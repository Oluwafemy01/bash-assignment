#!/bin/bash

#=============================================================#
report_date=$(date +"%Y-%m-%d")
extension=".log"
REPORT_FILE="logs/system_report_"
REPORT_OUTPUT="$REPORT_FILE""$report_date""$extension"
TARGET_DIR="/snap/core22/2411" >> "$REPORT_OUTPUT" # the mount point or directory to check
THRESHOLD=80 >> "$REPORT_OUTPUT" # the utilization percentage threshold

echo "Disk utilization for $TARGET_DIR:" >> "$REPORT_OUTPUT"

#---------------------------------------#
# Get the usage percentage for the root directory using the awk and sed
USAGE=$(df -h "$TARGET_DIR" | awk 'NR==2 {print $5}' | sed 's/%//')
echo "current usage for $TARGET_DIR is $USAGE%" >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

#check if utilization has exceeded threshold
if [[ "$USAGE" -ge "$THRESHOLD" ]]; then
    echo "Warning: Disk Usage is high on $TARGET_DIR (over $THRESHOLD%)" >> "$REPORT_OUTPUT"
fi
echo >> "$REPORT_OUTPUT"

#========================#
echo "Disk utilization" >> "$REPORT_OUTPUT"
df -h >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

#========================#
echo "Memory Utilization" >> "$REPORT_OUTPUT"
free -m >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

#=======================#
echo "CPU utilization" >> "$REPORT_OUTPUT"
uptime >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

##runing processes
ps aux >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

# count the total number of running processes
TOTAL_PROCESSES=$(ps aux --no-headers | wc -l)
echo "Total number of running processes: $TOTAL_PROCESSES" >> "$REPORT_OUTPUT"
echo >> "$REPORT_OUTPUT"

# display the top 5 memory consuming processes
TOP5=$(top -b -n 1 -o +%MEM | head -n 12)
echo "Top 5 Memory Consuming Processes: $TOP5" >> "$REPORT_OUTPUT"
