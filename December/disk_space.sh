#!/bin/bash

USAGE=$( df -hT | grep -v Filesystem )

while IFS= read -r line
do
    disk=$(echo "$line" | awk '{print $6}' | cut -d  "%" -f1 )
    parameters=$(echo "$line" | awk '{print $7}' )
    if [ $disk -ge 80 ]; then
         Message+= "High CPU utilization in $parameters : $disk \n " 
    fi
done <<< $USAGE

echo -e "$Message"