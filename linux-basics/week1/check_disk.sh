#!/bin/bash
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
	echo "WARNING: disk usage is ${USAGE}%"
else
	echo "ALL GOOD: disk usage is ${USAGE}%"
fi
echo "$(date): disk usage ${USAGE}%" >> ~/disk_check.log
