#!/bin/bash

source_dir=$1
days=${2:-14}

if [ -z "$source_dir" ]; then
    echo "[ERROR]: Missing parameters"
    echo "USAGE: $0 <source_dir> (days[optional])"
    exit 1 
fi

if [ ! -d $source_dir ]; then
    echo "the $source_dir is not exists"
    exit 1
fi

echo "scanning the $source_dir to get more than 14 days log files"
files=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z $files ]; then
    echo "no files available more than 14 days"
    echo 0
fi

while IFS= read -r file
do
    echo "files to be deleted $file"
    rm -rf $file
    echo "old files got deleted no files available"
done <<< $files