#!/bin/bash

source_dir=$1
dest_dir=$2
days=${3:-14 }
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)

if [ -z $source_dir ] || [ -z $dest_dir ];then
     echo " ERROR: parameters missing "
     echo " USAGE: $0 <source_dir> <dest_dir>{optional[days]}"
     exit 1
fi
if [ ! -d $source_dir ]; then
     echo "source dir is not exist"
     exit 1
fi
if [ ! -d $dest_dir ]; then
     echo "dest_dir is not exist"
     exit 1
fi

echo "scanning the log files olderthan 14 days"
FILES=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z $FILES ]; then
   echo " there is no log files exists older than 14 days "
   exit 0
fi

# while IFS= read -r file
# do
# echo "$file"
# done <<< $FILES

archive="$dest_dir/logs_archival-$TIMESTAMP.tar.gz"

sudo tar -czvf $archive $FILES

if [ $? -eq 0 ]; then
      echo "archival is success now removing the 14 days older files"
          while IFS= read -r file
          do
               sudo rm -rf $file
               echo "Deleting 14 days older log files success"
          done <<< $FILES
 else
  echo "archival is failed exiting...."
  exit 1          
fi
