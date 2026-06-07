#!/bin/bash

THRESHOLD=80

df -hP | awk 'NR>1 {print $5 " " $6}' | while read output;
do
    usage=$(echo $output | awk '{print $1}' | cut -d'%' -f1)
    partition=$(echo $output | awk '{print $2}')

    if [ $usage -ge $THRESHOLD ]; then
        echo "WARNING: $partition is ${usage}% full"
    fi
done
