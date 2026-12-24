#!/bin/bash
dnf install -y httpd
echo "My ASG + LB" > /var/www/html/index.html
systemctl start httpd