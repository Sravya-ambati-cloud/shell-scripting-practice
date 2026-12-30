#!/bin/bash
set -e

# For a Linux/EC2 system. Do not run in Git Bash.
sudo yum install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx
systemctl status nginx --no-pager

echo "Nginx installed and running"
