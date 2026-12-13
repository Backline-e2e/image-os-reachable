#!/bin/sh
# Prints the total disk usage every minute.
while true; do
  df -k | awk 'NR > 1 { used += $3 } END { print "used_kb", used }'
  sleep 60
done
