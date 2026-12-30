#!/bin/bash

read -p "Enter first number: " num1
read -p "Enter second number: " num2
read -p "Enter operator (+ - * /): " op

case "$op" in
    +)
        echo "Result: $((num1 + num2))"
        ;;
    -)
        echo "Result: $((num1 - num2))"
        ;;
    '*')
        echo "Result: $((num1 * num2))"
        ;;
    /)
        if [ "$num2" -eq 0 ]; then
            echo "Cannot divide by zero"
        else
            echo "Result: $((num1 / num2))"
        fi
        ;;
    *)
        echo "Invalid operator"
        ;;
esac
