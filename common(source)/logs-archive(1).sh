#!/bin/bash

source_dir=$1
destination_dir=$2
days=${3:-14}
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)

if[ -z $source_dir ] || [ -z $destination_dir ]; then
    echo "Parameters are required"
    echo "USAGE: $0 <source_dir> <destination_dir> {days}"
    exit 1
fi

if [ ! -d $source_dir ]; then
     echo "Source_dir is does not exists"
     exit 1
fi

if [ ! -d $destination_dir ]; then
     echo "destination_dir is does not exists"
     exit 1
fi

echo "scanning for log fiels older than 14 days"
files=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z $files ]; then
    echo "14 days older log files are not exists"
    exit 0
fi

archive="$destination_dir/log_archives-$TIMESTAMP.tar.gz"

echo "archiving 14 days older log files into $destination_dir "
sudo tar -czvf $archive $files

if [ $? -eq 0 ]; then
    echo "archival is success now deleting the old files "
    while IFS= read - r file
    do
        rm -rf $file
        echo "Deleting 14 days older log files success"
    done <<< $files
fi