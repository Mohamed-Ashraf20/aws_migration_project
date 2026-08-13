#!/bin/bash
set -e
URL='https://www.tooplate.com/zip-templates/2144_parallax_depth.zip'
ART_NAME='2144_parallax_depth'
TEMPDIR="/tmp/webfiles"

# Set Variables for Ubuntu
PACKAGE="apache2 wget unzip"
SVC="apache2"

echo "Running Setup on Ubuntu"
echo 
echo "Installing packages."
echo 
sudo apt update
sudo apt install $PACKAGE -y > /dev/null
echo

# Start & Enable Service
echo "Start & Enable HTTPD Service"
echo 
sudo systemctl start $SVC
sudo systemctl enable $SVC
echo

# Creating Temp Directory
echo "Starting Artifact Deployment"

mkdir -p "$TEMPDIR"
cd "$TEMPDIR" || exit 1
echo

wget $URL > /dev/null
unzip $ART_NAME.zip > /dev/null
sudo cp -r $ART_NAME/* /var/www/html/
echo

# Bounce Service
echo 
echo "Restarting HTTPD service"
echo 
sudo systemctl restart $SVC
echo

# Clean
echo 
echo "Removing Temporary Files"
echo "########################################"
rm -rf $TEMPDIR
echo "cleanup done"