#!/bin/bash

echo "Install NGNIX"
sudo apt update
sudo apt install -y nginx

echo "Ngnix homework"
cd /var/www/html/
for i in 1 2 3
do
    sudo touch "page$i.html"
    sudo chmod 644 "page$i.html"
    sudo chown www-data:www-data "page$i.html"
done

if systemctl is-active --quiet nginx; 
then
    echo "Nginx is running. Force restarting now..."
    sudo systemctl restart nginx
else
    echo "Nginx is dead. Starting it now..."
    sudo systemctl start nginx
fi


echo "The last 5 logs for Nginx:"
sudo journalctl -u nginx -n 5
