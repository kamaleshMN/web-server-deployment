#!/bin/bash

amazon-linux-extras install nginx1 -y

systemctl start nginx
systemctl enable nginx

echo "<h1>Nginx Web Server Running on AWS EC2</h1>" > /usr/share/nginx/html/index.html
