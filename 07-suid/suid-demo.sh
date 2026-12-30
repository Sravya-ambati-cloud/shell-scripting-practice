#!/bin/bash

# SUID is ignored on shell scripts on Linux.
# This script runs as the user who starts it, not as the file owner.
echo "I am running as: $(whoami)"
id
