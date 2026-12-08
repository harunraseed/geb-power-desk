#!/bin/bash
# GEB Power Desk - Day 1 VM setup
# Run this INSIDE the Linux VM, after you connect with SSH:
#   git clone https://github.com/harunraseed/geb-power-desk.git
#   bash geb-power-desk/day1/scripts/setup-vm.sh
#
# What it does:
#   1. Installs the nginx web server
#   2. Copies the GEB Power Desk website into nginx's folder
#   3. Writes the VM name into server.txt, so the home page shows which server served it

set -e

echo "Step 1 of 3: Installing the nginx web server..."
sudo apt-get update -y
sudo apt-get install -y nginx

echo "Step 2 of 3: Copying the website..."
SITE_DIR="$(cd "$(dirname "$0")/../site" && pwd)"
sudo rm -f /var/www/html/index.nginx-debian.html
sudo cp -r "$SITE_DIR"/* /var/www/html/

echo "Step 3 of 3: Writing the server name..."
echo "Azure VM: $(hostname)" | sudo tee /var/www/html/server.txt > /dev/null

sudo systemctl enable --now nginx

echo ""
echo "Done! The website is running inside this VM."
echo "Test it here:   curl -s localhost | grep '<title>'"
echo "Then open http://<your-VM-public-IP> in your browser."
