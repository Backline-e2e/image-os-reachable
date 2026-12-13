#!/bin/sh
# Polls the URL in CHECK_URL every minute and logs whether it answered.
while true; do
  if wget -q -T 10 -O /dev/null "$CHECK_URL"; then
    echo "$(date -u +%FT%TZ) up $CHECK_URL"
  else
    echo "$(date -u +%FT%TZ) down $CHECK_URL"
  fi
  sleep 60
done
