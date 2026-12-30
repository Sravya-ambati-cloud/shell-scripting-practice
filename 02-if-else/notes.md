# If-Else in Shell Scripting

`if-else` is used for decision making. The script checks a condition
and runs one block of commands if the condition is true, or another
block if it is false.

## Syntax

```bash
if [ condition ]; then
    # runs when the condition is true
elif [ another_condition ]; then
    # runs when the first condition is false
    # and this condition is true
else
    # runs when all conditions are false
fi
```

- `then` starts the block for a true condition.
- `elif` means "else if" and checks another condition.
- `else` runs when no condition is true.
- `fi` ends the if block. It is `if` written in reverse.
- Spaces are important inside `[ ]`. Write `[ -d "$dir" ]`,
  not `[-d "$dir"]`.

```mermaid
flowchart TD
    A[Check condition] --> B{True?}
    B -->|Yes| C[Run then block]
    B -->|No| D[Run else block]
    C --> E[Continue script]
    D --> E
```

## File and directory tests

| Test | Meaning |
| --- | --- |
| `-e file` | File or directory exists |
| `-f file` | Regular file exists |
| `-d dir` | Directory exists |
| `-r file` | File is readable |
| `-w file` | File is writable |
| `-x file` | File is executable |
| `-s file` | File exists and is not empty |

### Check a directory

```bash
dir="$HOME"

if [ -d "$dir" ]; then
    echo "The $dir directory exists"
else
    echo "The $dir directory does not exist"
fi
```

On an EC2 Linux system, the same idea can check a path such as
`/home/ec2-user`.

### Check a file

```bash
file="../README.md"

if [ -f "$file" ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
```

On Linux, a common example is checking `/etc/passwd`.

## Number tests

| Operator | Meaning |
| --- | --- |
| `-eq` | Equal to |
| `-ne` | Not equal to |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal to |
| `-le` | Less than or equal to |

```bash
num=15

if [ "$num" -gt 10 ]; then
    echo "$num is greater than 10"
elif [ "$num" -eq 10 ]; then
    echo "$num is equal to 10"
else
    echo "$num is less than 10"
fi
```

Inside `[ ]`, use `-gt` for numbers. Do not use `>`, because the
shell treats `>` as output redirection.

## String tests

| Test | Meaning |
| --- | --- |
| `[ "$a" = "$b" ]` | Strings are equal |
| `[ "$a" != "$b" ]` | Strings are not equal |
| `[ -z "$a" ]` | String is empty |
| `[ -n "$a" ]` | String is not empty |

Always quote variables in tests, for example `"$num"` and `"$dir"`.
Quotes protect the script when a value is empty or contains spaces.

## Interview one-liner

In Bash, `if [ condition ]; then ... elif ... else ... fi` is used
for decision making, with file tests such as `-d` and `-f` and
number tests such as `-gt`, `-lt` and `-eq`.

## Interview questions and answers

### 1. What is if-else used for in shell scripting?
It is used for decision making. The script checks a condition and
runs different commands depending on whether the condition is true
or false.

### 2. What is the difference between `-d`, `-f` and `-e`?
`-d` checks whether a directory exists, `-f` checks whether a
regular file exists, and `-e` checks whether a file or directory
exists.

### 3. Why do we use `-gt` instead of `>` for numbers in `[ ]`?
Inside `[ ]`, number comparison uses operators such as `-gt`, `-lt`
and `-eq`. The `>` symbol means output redirection to the shell, so
using it in a test can create or overwrite a file.

### 4. Why are spaces important in `[ -d "$dir" ]`?
`[` is a test command, so its parts must be separate arguments.
Without spaces, for example `[-d "$dir"]`, the shell does not
understand it as a test.

### 5. What do `elif` and `fi` mean?
`elif` means "else if" and checks another condition when the first
one is false. `fi` ends the if block.
