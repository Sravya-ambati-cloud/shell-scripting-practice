# While Loop in Shell Scripting

A `while` loop repeats commands as long as a condition is true.
The condition is checked before every round.

## Syntax

```bash
while [ condition ]; do
    # commands
done
```

- `while` starts the loop.
- The condition is checked first. If it is false at the start,
  the loop body does not run even once.
- `do` starts the loop body.
- `done` ends the loop.
- Something inside the loop must change the condition, otherwise
  the loop runs forever. This is called an infinite loop.

```mermaid
flowchart TD
    A[Check condition] --> B{True?}
    B -->|Yes| C[Run commands]
    C --> A
    B -->|No| D[Continue script]
```

Bash does not have a separate `do-while` loop like some other
languages. A normal `while` loop checks the condition first.

## Counting

```bash
i=1

while [ "$i" -le 5 ]; do
    echo "$i"
    i=$((i + 1))
done
```

`i=$((i + 1))` increases `i` by 1. Without this line, `i` stays
at 1 and the loop never ends.

## Countdown

```bash
i=5

while [ "$i" -ge 1 ]; do
    echo "$i"
    i=$((i - 1))
done
```

## Sum of numbers

```bash
i=1
sum=0

while [ "$i" -le 5 ]; do
    sum=$((sum + i))
    i=$((i + 1))
done

echo "Sum is $sum"
```

This adds `1 + 2 + 3 + 4 + 5` and prints `Sum is 15`.

## Taking input with read

```bash
read -p "Enter your name: " name
echo "Hello $name"
```

`read` takes input from the user and stores it in a variable.
`-p` shows a prompt message before the input.

## Guessing game

```bash
secret=7

read -p "Guess the number: " guess

while [ "$guess" -ne "$secret" ]; do
    echo "Wrong guess, try again"
    read -p "Guess the number: " guess
done

echo "Correct guess"
```

The loop keeps asking until the guess equals the secret number.

## Reading a file line by line

```bash
while read -r line; do
    echo "$line"
done < file.txt
```

This is a common admin pattern for processing a file one line at
a time. `-r` stops `read` from treating backslashes specially.

## until loop

`until` is the opposite of `while`. It runs while the condition
is false and stops when the condition becomes true.

```bash
i=1

until [ "$i" -gt 5 ]; do
    echo "$i"
    i=$((i + 1))
done
```

## Interview one-liner

A Bash `while` loop repeats commands as long as its condition is
true, checking the condition before each round, and the loop
variable must be updated inside to avoid an infinite loop.

## Interview questions and answers

### 1. When do we use a while loop instead of a for loop?
A `for` loop is used when the list or count is known. A `while`
loop is used when we repeat until a condition changes, for
example waiting for a service, reading a file, or taking input
until it is correct.

### 2. What happens if we forget to update the loop variable?
The condition stays true forever and the script goes into an
infinite loop. It can be stopped with `Ctrl+C`.

### 3. Does a while loop run at least once?
No. The condition is checked before the first round, so if it is
false at the start, the body never runs.

### 4. What is the difference between `while` and `until`?
`while` runs as long as the condition is true. `until` runs as
long as the condition is false.

### 5. How do we read a file line by line in Bash?
With `while read -r line; do ... done < file.txt`, which reads
one line into the variable in each round.
