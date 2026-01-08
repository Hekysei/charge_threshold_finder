#!/bin/bash

OUTPUT_FILE="res.txt"
BATTERY=$(upower -e | grep 'BAT')

echo "Battery monitoring is running. Data is written to $OUTPUT_FILE"

while true; do
  timestamp=$(date '+%Y-%m-%d %H:%M:%S')
  
  result=$(upower -i $BATTERY 2>/dev/null | \
    grep -E "^\s+(voltage|energy|percentage):" | \
    tr -d '\n' | sed 's/ \{2,\}/ /g')
  
  echo "[$timestamp] $result" >> "$OUTPUT_FILE"
  
  sleep 30
done
