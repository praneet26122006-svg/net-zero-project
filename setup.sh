#!/bin/bash

echo "Updating system..."
sudo apt update -y

echo "Installing Nginx..."
sudo apt install nginx -y

echo "Installing PHP..."
sudo apt install php-fpm php-mysql -y

echo "Enabling Nginx..."
sudo systemctl enable nginx
sudo systemctl start nginx

echo "Installing SSL (Certbot)..."
sudo apt install certbot python3-certbot-nginx -y

echo "Setup Completed Successfully!"