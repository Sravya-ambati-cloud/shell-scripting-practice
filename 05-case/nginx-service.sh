#!/bin/bash

# For a Linux/EC2 system with Nginx. Do not run in Git Bash.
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
