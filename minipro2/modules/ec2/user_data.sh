#!/bin/bash
set -e

# httpd, PHP 설치
dnf install -y httpd php php-fpm php-mysqli

# PHP 테스트 페이지 생성
echo '<h1>Mini Project 2</h1>' > /var/www/html/index.php
echo "<?php echo 'Web Server $RANDOM'; ?>" >> /var/www/html/index.php
echo 'DirectoryIndex index.php' > /etc/httpd/conf.d/web-index.conf

# 웹 서비스 시작
systemctl enable --now php-fpm
systemctl enable --now httpd
