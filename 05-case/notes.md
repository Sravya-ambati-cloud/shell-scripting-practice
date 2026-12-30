# Case Statement in Shell Scripting

The `case` statement matches one value against several patterns
and runs the commands for the first matching pattern. It is
cleaner than a long `if-elif` chain when checking one variable
against fixed options, such as a menu choice or a service action.

## Syntax

```bash
case "$variable" in
    pattern1)
        # commands
        ;;
    pattern2|pattern3)
        # commands
        ;;
    *)
        # default: runs when nothing matches
        ;;
esac
```

- `case ... in` starts the statement.
- Each pattern ends with `)`.
- `;;` ends one pattern's commands. Without it, Bash continues
  into the next pattern.
- `|` means "or": `pattern2|pattern3` matches either value.
- `*)` is the default pattern. `*` matches anything, so it runs
  when no other pattern matches.
- `esac` ends the statement. It is `case` written in reverse.

```mermaid
flowchart TD
    A[Take the value] --> B{Matches a pattern?}
    B -->|Yes| C[Run that pattern's commands]
    B -->|No| D[Run default pattern]
    C --> E[Continue script]
    D --> E
```

## Traffic light

```bash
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
```

## Day of the week

```bash
read -p "Enter day number (1-7): " day

case "$day" in
    1) echo "Monday" ;;
    2) echo "Tuesday" ;;
    3) echo "Wednesday" ;;
    4) echo "Thursday" ;;
    5) echo "Friday" ;;
    6) echo "Saturday" ;;
    7) echo "Sunday" ;;
    *) echo "Invalid day number" ;;
esac
```

## Calculator

```bash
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
```

Important: the multiplication pattern is written as `'*'`, in
quotes. A bare `*` is the wildcard that matches anything, so
`*)` would act as the default pattern instead of matching the
`*` operator.

Bash arithmetic with `$(( ))` works with whole numbers only, so
`7 / 2` gives `3`, not `3.5`.

## Service control example

On a Linux server, `case` is commonly used for service actions:

```bash
read -p "Enter action (start/stop/restart/status): " action

case "$action" in
    start)
        sudo systemctl start nginx
        ;;
    stop)
        sudo systemctl stop nginx
        ;;
    restart)
        sudo systemctl restart nginx
        ;;
    status)
        systemctl status nginx
        ;;
    *)
        echo "Usage: start, stop, restart or status"
        ;;
esac
```

This script is for a Linux/EC2 system with Nginx and `systemctl`.
Do not run it in Git Bash on Windows.

## Interview one-liner

The Bash `case` statement matches one value against several
patterns, ending each pattern with `;;`, using `*)` as the
default, and closing with `esac`; it is cleaner than long
if-elif chains for fixed options like menu or service actions.

## Interview questions and answers

### 1. When do we use `case` instead of `if-elif`?
When one variable is checked against many fixed values, such as
menu choices, operators or service actions. `case` is shorter
and easier to read than a long `if-elif` chain.

### 2. What does `;;` do?
It ends the commands for one pattern, so Bash does not continue
into the next pattern.

### 3. What is the `*)` pattern?
It is the default pattern. Since `*` matches anything, it runs
when no other pattern matches, similar to `else` in if-else.

### 4. How do we match more than one value in one pattern?
With `|`, for example `start|restart)` matches either value.

### 5. Why is the multiplication pattern written as `'*'`?
Because a bare `*` is a wildcard that matches anything. Quoting
it makes Bash match the literal `*` character, which is the
multiplication operator.
