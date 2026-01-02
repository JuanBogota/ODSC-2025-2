#!/bin/bash
dir=$1
perm=$2
for archivo in "$dir"/*; do
    if [ "$(stat -c "%A" "$archivo")" = "$perm" ]; then
        echo "$archivo"
    fi
done
