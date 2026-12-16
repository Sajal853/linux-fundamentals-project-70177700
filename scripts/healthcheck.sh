#!/bin/bash
# Check that the website health endpoint returns HTTP 200, and log the result.
URL="${1:-http://localhost/health.txt}"
LOG_DIR="$HOME/logs"
LOG_FILE="$LOG_DIR/healthcheck.log"
mkdir -p "$LOG_DIR" || { echo "ERROR: cannot create $LOG_DIR" >&2; exit 1; }
if [ -z "$URL" ]; then echo "ERROR: URL is empty" >&2; exit 1; fi
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")
if [ "$CODE" = "200" ]; then
  echo "$(date '+%Y-%m-%d %H:%M:%S') OK $URL returned $CODE" >> "$LOG_FILE"
  echo "OK: $URL returned $CODE"
  exit 0
else
  echo "$(date '+%Y-%m-%d %H:%M:%S') FAIL $URL returned $CODE" >> "$LOG_FILE"
  echo "ERROR: $URL returned $CODE, expected 200" >&2
  exit 1
fi
