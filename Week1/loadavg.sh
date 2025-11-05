#!/bin/bash

echo "timestamp,load" > loadavg.csv
while true; do
    t=$(date)
    l=$(top -l 1 | grep "Load Avg" | awk '{print $3}' | tr -d ',')
    echo "$t,$l" >> loadavg.csv
    sleep 5
done
