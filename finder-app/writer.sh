#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Error: You must provide <writefile> and <writestr>"
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile="$1"
writestr="$2"

touch writefile

mkdir -p "$(dirname "$writefile")"

echo "$writestr" > "$writefile"

echo "Wrote content to: $writefile"