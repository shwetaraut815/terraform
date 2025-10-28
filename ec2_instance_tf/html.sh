#!/bin/bash
yum update -y
yum install nginx -y
systemctl start nginx
systemctl enable nginx

sleep 10
cd /usr/share/nginx/html
sudo sh -c 'echo "nginx ec2 terraform" > /usr/share/nginx/html/index.html'
chmod 777 index.html
systemctl restart nginx