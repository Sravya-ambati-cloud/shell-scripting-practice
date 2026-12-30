#!/bin/bash

read -p "Enter traffic light colour: " colour

case "$colour" in
    red)
        echo "Stop"
        ;;
    yellow)
        echo "Get ready"
        ;;
    green)
        echo "Go"
        ;;
    *)
        echo "Invalid colour"
        ;;
esac
