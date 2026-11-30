#!/bin/bash
HOST=$(hostname)
DATE=$(date +%Y-%m-%d)
USER_NAME=$(whoami)
echo "Hostname: $HOST"
echo "Date: $DATE"
echo "User: $USER_NAME"
df -h /
