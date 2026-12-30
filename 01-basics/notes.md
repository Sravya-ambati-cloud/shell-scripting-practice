# Shell Scripting Basics

## What is a shell?

A shell is a program that works as an interface between the user and
the operating system kernel. It takes our commands, interprets them,
and asks the kernel to execute them.

- The terminal is the window where we type.
- The shell is the program running inside the terminal.
- Bash is a popular shell in Linux.
- The kernel is the core of the operating system. It manages the CPU,
  memory, processes and devices, and works as an interface between
  software and hardware.

```mermaid
flowchart LR
    A[User] --> B[Shell - Bash]
    B --> C[Kernel]
    C --> D[Hardware]
```

## Checking shells on Linux

```bash
echo $0
cat /etc/shells
grep "^$USER:" /etc/passwd
```

- `echo $0` shows the current shell in an interactive terminal.
  Inside a script, `$0` is the script name.
- `cat /etc/shells` lists the login shells available on the system.
- In `/etc/passwd`, the last field of a user's line is that user's
  default login shell.

## What is a shell script?

A shell script is a file containing shell commands. Running the script
runs those commands one by one. The `.sh` extension is a convention;
it helps us identify the file as a shell script.

## Shebang

The first line of a Bash script is called the shebang:

```bash
#!/bin/bash
```

It tells the operating system to run this script using Bash.

## Making a script executable

```bash
ls -l first-script.sh
chmod +x first-script.sh
./first-script.sh
```

- A new script usually does not have execute permission.
- `chmod +x` adds execute permission.
- `./` means the current directory. We use it because the current
  directory is normally not in the PATH, for security.
- `bash first-script.sh` also runs the script, and it works even
  without execute permission.

## Command substitution

```bash
echo "Today is: $(date)"
echo "My current directory is: $(pwd)"
```

`$(...)` runs the command inside and puts its output in that place.
This is called command substitution.

Lines starting with `#` are comments. The shell ignores them, except
the shebang on the first line.

## Interview one-liner

A shell is an interface between the user and the kernel; a shell
script is a file of shell commands, starting with a shebang such as
`#!/bin/bash`, made executable with `chmod +x` and run with
`./script.sh`.

## Interview questions and answers

### 1. What is a shell?
A shell is a program that takes commands from the user, interprets
them and asks the kernel to execute them. Bash is a common Linux shell.

### 2. What is the difference between the shell and the kernel?
The shell is the user-facing command interpreter. The kernel is the
core of the operating system; it manages hardware resources such as
CPU, memory, processes and devices.

### 3. What is the shebang line?
The shebang, for example `#!/bin/bash`, is the first line of a script.
It tells the operating system which interpreter should run the script.

### 4. Why do we run `chmod +x script.sh` and then `./script.sh`?
`chmod +x` gives the file execute permission. `./` tells the shell
that the script is in the current directory, because the current
directory is normally not in the PATH.

### 5. How do you check the current shell and available shells?
`echo $0` shows the current shell in an interactive terminal.
`cat /etc/shells` lists the login shells available on a Linux system.
