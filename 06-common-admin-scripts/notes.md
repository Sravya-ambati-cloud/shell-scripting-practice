# Common Admin Scripts

These scripts automate common Linux administration tasks:
installing and removing Nginx, updating the system, and taking
a backup.

> Warning: These scripts use `sudo`, `yum` and `systemctl`.
> They are written for a Linux/EC2 system. Do not run them in
> Git Bash on Windows. Read every admin script carefully before
> running it on a server.

## Package managers

| System | Package manager |
| --- | --- |
| Amazon Linux 2, CentOS, RHEL 7 | `yum` |
| Amazon Linux 2023, RHEL 8/9 | `dnf` |
| Ubuntu, Debian | `apt` |

The examples here use `yum`, as in my class notes. On a newer
system, replace `yum` with `dnf`, or use `apt` on Ubuntu.

## Install Nginx

```bash
#!/bin/bash
set -e

sudo yum install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx
systemctl status nginx --no-pager

echo "Nginx installed and running"
```

- `-y` answers "yes" automatically to install questions.
- `systemctl start` starts the service now.
- `systemctl enable` makes the service start automatically
  after every reboot.
- `set -e` stops the script if a command fails, instead of
  continuing with the next steps.

## Uninstall Nginx

```bash
#!/bin/bash
set -e

sudo systemctl stop nginx
sudo systemctl disable nginx
sudo yum remove -y nginx

echo "Nginx removed"
```

- `systemctl stop` stops the running service.
- `systemctl disable` removes it from automatic startup.
- `yum remove` uninstalls the package.

Always stop and disable a service before removing its package.

## System update

```bash
#!/bin/bash
set -e

sudo yum update -y

echo "System updated"
```

`yum update` updates installed packages to their latest
available versions. On production servers, updates are usually
tested first and done in a planned maintenance window, because
a package update can change behaviour or need a restart.

## Backup with tar

```bash
#!/bin/bash
set -e

src_dir="$HOME/documents"
backup_dir="$HOME/backups"
timestamp=$(date +%Y%m%d_%H%M%S)

mkdir -p "$backup_dir"
tar -czf "$backup_dir/backup_$timestamp.tar.gz" -C "$src_dir" .

echo "Backup created: $backup_dir/backup_$timestamp.tar.gz"
```

- Variable names use underscores, such as `src_dir` and
  `backup_dir`. Bash variable names cannot contain hyphens.
- `$(date +%Y%m%d_%H%M%S)` creates a timestamp such as
  `20261230_153000`, so every backup file has a unique name.
- `mkdir -p` creates the backup directory if it does not exist,
  and does not error if it already exists.
- `tar -czf` creates a compressed archive:
  - `c` = create
  - `z` = compress with gzip
  - `f` = write to the named file
- `-C "$src_dir" .` archives the contents of the source
  directory.
- Variables are quoted, for example `"$backup_dir"`, so paths
  with spaces do not break the script.

To extract a backup later:

```bash
tar -xzf backup_20261230_153000.tar.gz
```

Here `x` means extract.

## Interview one-liner

Common admin scripts automate tasks such as installing Nginx
with yum, controlling it with systemctl start and enable,
updating packages, and creating timestamped tar backups, using
set -e so the script stops when a command fails.

## Interview questions and answers

### 1. What is the difference between `systemctl start` and `systemctl enable`?
`start` runs the service now. `enable` makes it start
automatically at boot. A service can be enabled but not running,
or running but not enabled.

### 2. What does `set -e` do in a script?
It makes the script exit immediately when a command fails,
instead of continuing. This is important in admin scripts so a
failed install does not lead to later steps running on a broken
setup.

### 3. What do the flags in `tar -czf` mean?
`c` creates an archive, `z` compresses it with gzip, and `f`
writes it to the file named after the flags.

### 4. Why do we add a timestamp to a backup file name?
So each backup gets a unique name and old backups are not
overwritten. The timestamp also shows when the backup was taken.

### 5. Why are variables quoted, for example `"$backup_dir"`?
Quoting stops word splitting. If a path contains spaces, the
unquoted variable would be treated as several separate words
and the command would fail or act on the wrong path.
