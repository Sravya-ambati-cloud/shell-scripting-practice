#!/bin/bash

# This script checks whether a directory exists.
dir="$HOME"

if [ -d "$dir" ]; then
    echo "The $dir directory exists"
else
    echo "The $dir directory does not exist"
fi
