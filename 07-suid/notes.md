# SUID Permission

SUID (Set User ID) is a special permission. When an executable
file has SUID, it runs with the privileges of the file owner,
not the user who runs it.

## How it looks

```bash
ls -l /usr/bin/passwd
# -rwsr-xr-x 1 root root ... /usr/bin/passwd
```

The `s` in the owner execute position (`rws`) shows SUID is set.
If the owner execute permission is missing, it shows as capital
`S`, which means SUID is set but the file is not executable by
the owner.

## Why passwd needs SUID

Normal users must change their own password, but passwords are
stored in `/etc/shadow`, which only root can write. The `passwd`
command is owned by root and has SUID, so when a normal user
runs it, it runs with root privileges for that task only.

## Setting and removing SUID

```bash
sudo chown root program
sudo chmod u+s program
ls -l program
```

Numeric form:

```bash
sudo chmod 4755 program
```

The leading `4` is SUID. `755` is the normal `rwxr-xr-x`.

Remove SUID:

```bash
sudo chmod u-s program
```

## Finding SUID files

Admins audit SUID files because they are a security risk:

```bash
find / -perm -4000 -type f 2>/dev/null
```

- `-perm -4000` matches files with the SUID bit.
- `2>/dev/null` hides permission-denied errors.

## Important: SUID does not work on shell scripts

On Linux, SUID is ignored for shell scripts (files starting with
`#!/bin/bash`). This is done for security. So even if a script
is owned by root and has `chmod u+s`, running it will not make
`whoami` print `root`. It runs as the user who started it.

SUID works on compiled binary programs, such as `/usr/bin/passwd`.

Also, for SUID to give root privileges, the file owner must be
root. If the owner is a normal user such as `ec2-user`, the
program runs with that user's privileges, not root.

## Security risk

If a root-owned SUID program has a bug or can be misused, a
normal user may gain root access. This is called privilege
escalation. So:

- Do not set SUID on programs unless it is really needed.
- Audit SUID files regularly with the `find` command above.
- Never give SUID to a shell or an editor.

## Related special permissions

| Permission | Numeric | Meaning |
| --- | --- | --- |
| SUID | `4000` | Run with file owner's privileges |
| SGID | `2000` | Run with file group's privileges; on a directory, new files inherit the directory's group |
| Sticky bit | `1000` | On a directory such as `/tmp`, only the file owner can delete their files |

## Interview one-liner

SUID is a special permission, shown as `s` in the owner execute
position and set with chmod u+s or 4755, that makes a binary run
with the file owner's privileges, as with /usr/bin/passwd; it is
ignored on shell scripts and must be audited because root SUID
programs are a privilege-escalation risk.

## Interview questions and answers

### 1. What is SUID?
Set User ID. An executable with SUID runs with the privileges of
the file owner instead of the user running it.

### 2. Give a real example of SUID.
`/usr/bin/passwd`. It is owned by root with SUID, so normal
users can update their password in `/etc/shadow`, which only
root can normally write.

### 3. How do you set SUID and how is it shown?
With `chmod u+s file` or `chmod 4755 file`. It is shown as `s`
in the owner execute position, for example `-rwsr-xr-x`.

### 4. Does SUID work on shell scripts?
No. Linux ignores SUID on scripts for security. It works only
on compiled binary programs.

### 5. How do you find all SUID files on a system?
With `find / -perm -4000 -type f 2>/dev/null`.

### 6. Why is SUID a security risk?
A root-owned SUID program runs with root privileges. If it has
a flaw, a normal user could use it to gain root access, which
is privilege escalation.
