#!/bin/bash
report_date=$(date +"%Y-%m-%d")
extension=".log"
REPORT_FILE="logs/process_report"
REPORT_OUTPUT="$REPORT_FILE""$report_date""$extension"
read -p "Enter process name: " Process >> "$REPORT_OUTPUT"

# Check if snapd is active
systemctl status "$Process" >> "$REPORT_OUTPUT" 

if  systemctl is-active --quiet "$Process"; then
    echo "$Process is already running. No action required..." >> "$REPORT_OUTPUT"
elif ! systemctl is-active --quiet "$Process"; then
    echo "$Process is starting now..." >> "$REPORT_OUTPUT"
    sudo systemctl start "$Process" >> "$REPORT_OUTPUT"
    sudo systemctl status "$Process" >> "$REPORT_OUTPUT"
fi

