#!/bin/bash
dnf install -y httpd
echo "My Modules" > /var/www/html/index.hmtl
systemctl enable --now httpd