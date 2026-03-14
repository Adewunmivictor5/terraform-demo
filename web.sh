#!/bin/bash

# Log all output for debugging
exec > /var/log/user-data.log 2>&1

# Update and install required packages
apt-get update -y
apt-get install -y wget unzip apache2

# Start and enable Apache
systemctl start apache2
systemctl enable apache2

# Download with retry
cd /tmp
for i in 1 2 3; do
  wget -q https://www.tooplate.com/zip-templates/2117_infinite_loop.zip && break
  sleep 5
done

unzip -o 2117_infinite_loop.zip
cp -r 2117_infinite_loop/* /var/www/html/

# Set ownership and permissions
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

# Clean up
rm -rf /tmp/2117_infinite_loop.zip /tmp/2117_infinite_loop

# Restart Apache
systemctl restart apache2
