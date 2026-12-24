#!/bin/bash
# docker 설치
sudo dnf install -y docker
# docker 서비스 기동
sudo systemctl enable --now docker

#
# web 설정
#
sudo dnf install -y httpd
echo "myDevEC2" | sudo tee -a /var/www/html/index.html
sudo systemctl enable --now httpd

