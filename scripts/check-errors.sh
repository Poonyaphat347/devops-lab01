#!/bin/bash

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
  echo "Error: File '$LOG_FILE' not found."
  exit 2
fi

ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")

if [ "$ERROR_COUNT" -gt 0 ]; then
  echo "FAIL: Found $ERROR_COUNT errors in $LOG_FILE"
  exit 1
else
  echo "PASS: No errors found in $LOG_FILE"
  exit 0
fi
