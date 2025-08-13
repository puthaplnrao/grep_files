#!/bin/bash

# Path to your log file
LOG_FILE="logfile.log"

# Get the current time and the time 15 minutes ago
CURRENT_TIME=$(date +"%Y-%m-%d %H:%M:%S")
START_TIME=$(date -d "15 minutes ago" +"%Y-%m-%d %H:%M:%S")

# Loop indefinitely
while true; do
    echo "Checking log entries from $START_TIME to $CURRENT_TIME"

    # Print log entries from the last 15 minutes
    awk -v start="$START_TIME" -v end="$CURRENT_TIME" '{
        log_time=$1 " " $2
        if (log_time >= start && log_time <= end) {
            print $0
        }
    }' $LOG_FILE

    # Sleep for a minute before checking again
    sleep 60

    # Update the current time and the start time for the next iteration
#    CURRENT_TIME=$(date +"%Y-%m-%d %H:%M:%S")
#    START_TIME=$(date -d "15 minutes ago" +"%Y-%m-%d %H:%M:%S")
	CURRENT_TIME=$(date +"%d/%b/%Y:%H:%M:%S")
	START_TIME=$(date -d "15 minutes ago" +"%d/%b/%Y:%H:%M:%S")
done
