#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Error: You must provide <filesdir> and <searchstr>"
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -e "$filesdir" ]; then
    echo "The path does not exist on the filesystem."
    exit 1
fi


file_count=$(find "$filesdir" -type f | wc -l)
line_count=$(grep -rF "$searchstr" "$filesdir" | wc -l)

echo "The number of files are ${file_count} and the number of matching lines are ${line_count}"