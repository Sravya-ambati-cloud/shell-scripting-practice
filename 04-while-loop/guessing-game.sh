#!/bin/bash

secret=7

read -p "Guess the number: " guess

while [ "$guess" -ne "$secret" ]; do
    echo "Wrong guess, try again"
    read -p "Guess the number: " guess
done

echo "Correct guess"
