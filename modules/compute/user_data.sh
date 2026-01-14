#!/bin/bash
set -e

# Update system packages
dnf update -y

# Install nginx
dnf install -y nginx

# Enable nginx to start on boot
systemctl enable nginx

# Start nginx now
systemctl start nginx

# Simple health page
echo "<h1>Nginx is running on $(hostname)</h1>" > /usr/share/nginx/html/index.html
