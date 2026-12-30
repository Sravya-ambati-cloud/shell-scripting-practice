#!/bin/bash

# For a Linux system: list all SUID files for a security audit.
find / -perm -4000 -type f 2>/dev/null
