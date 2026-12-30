#!/bin/bash

# This script checks whether a file exists.
file="../README.md"

if [ -f "$file" ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
