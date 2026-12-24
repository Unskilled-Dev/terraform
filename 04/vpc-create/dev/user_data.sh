#!/bin/bash
dnf install -y httpd
echo "my WEB" > /var/www/html/index.html
systemctl enable --now httpd
