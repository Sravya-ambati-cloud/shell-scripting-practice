# For Loop in Shell Scripting

A `for` loop repeats commands for each item in a list, or for a
known number of times.

## Syntax: loop over a list

```bash
for item in list; do
    # commands
done
```

- `for` starts the loop.
- `item` is a variable. It takes one value from the list each time.
- `do` starts the loop body.
- `done` ends the loop.

```mermaid
flowchart TD
    A[Take next item from list] --> B[Run commands]
    B --> C{More items?}
    C -->|Yes| A
    C -->|No| D[Continue script]
```

## Print numbers

```bash
for i in 1 2 3 4 5; do
    echo "$i"
done
```

The same loop using a range:

```bash
for i in {1..5}; do
    echo "$i"
done
```

`{1..5}` is brace expansion. Bash expands it to `1 2 3 4 5`.
A step can also be given, for example `{1..10..2}` gives
`1 3 5 7 9`.

## Print names

```bash
for name in Sravya Kiwi Linux DevOps; do
    echo "Hello $name"
done
```

Each name is stored in `$name`, one at a time.

## C-style for loop

```bash
for ((i=1; i<=5; i++)); do
    echo "$i"
done
```

- `i=1` is the starting value.
- `i<=5` is the condition. The loop runs while it is true.
- `i++` increases `i` by 1 after each round.

## Multiplication table

```bash
num=5

for ((i=1; i<=10; i++)); do
    result=$((num * i))
    echo "$num x $i = $result"
done
```

`$(( ))` is arithmetic expansion. It calculates numbers, for
example `$((5 * 3))` gives `15`.

## Loop over files

```bash
for file in *.sh; do
    echo "$file"
done
```

`*.sh` expands to all files ending with `.sh` in the current
directory. This is useful for admin tasks such as checking,
copying or backing up many files.

## break and continue

- `break` stops the loop completely.
- `continue` skips the rest of the current round and moves to
  the next item.

## Interview one-liner

A Bash `for` loop repeats commands for each item in a list or for
a known count, using `for item in list; do ... done` or the
C-style `for ((i=1; i<=5; i++))`.

## Interview questions and answers

### 1. When do we use a for loop?
When we know the list of items or the number of repetitions, for
example looping over files, users, servers or numbers.

### 2. What is the difference between the list form and C-style form?
The list form, `for name in a b c; do ... done`, takes one item
at a time from a list. The C-style form,
`for ((i=1; i<=5; i++))`, uses a counter with a start value, a
condition and an increment.

### 3. What does `{1..5}` mean?
It is brace expansion. Bash expands `{1..5}` into `1 2 3 4 5`
before the loop runs.

### 4. What is `$(( ))` used for?
It is arithmetic expansion, used for calculations such as
`$((num * i))`.

### 5. What is the difference between `break` and `continue`?
`break` exits the loop completely. `continue` skips only the
current round and moves to the next item.
