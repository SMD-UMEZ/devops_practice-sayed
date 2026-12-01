#!/bin/bash

source_dir=$1
days=${2:-14 }

if [ -z $source_dir ];then
     echo " ERROR: parameters missing "
     echo " USAGE: $0 <source_dir> {optional[days]}"  
     exit 1
fi