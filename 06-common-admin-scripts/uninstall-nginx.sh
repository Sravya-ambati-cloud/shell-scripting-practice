#!/bin/bash
set -e

# For a Linux/EC2 system. Do not run in Git Bash.
sudo systemctl stop nginx
sudo systemctl disable nginx
sudo yum remove -y nginx

echo "Nginx removed"
