#!/bin/bash

DB_PASS_FILE=/var/nirvashare/dbpass

terminate()
{
    echo ""
    echo "Installation terminated"
    exit 0
}




echo ""
echo "NirvaShare Installation Utility."
echo ""
echo "This script will install NirvaShare API service and dependencies."
echo "Make sure you have root or sudo access before proceeding."
echo ""

while true; do
    read -p "Do you want to continue? (y/n)? " yn
    case $yn in
        [Yy] ) break;;
        [Nn] ) terminate; exit;;
        * ) echo "Please answer yes or no (y/n).";;
    esac
done


if [ -ne /var/nirvashare/install-app.yml ]
then
    echo
    echo "Please install other required NirvaShare services."
    terminate

fi

if [ -e /var/nirvashare/install-api.yml ]
then
    echo
    echo "API service is already installed in this system."
    terminate

fi



# NirvaShare installation


sudo curl -L "https://raw.githubusercontent.com/nirvashare/nirvashare/main/docker/common/install-api.yml" -o /var/nirvashare/install-api.yml

export COMPOSE_IGNORE_ORPHANS=true
docker compose -f /var/nirvashare/install-api.yml up -d

echo ""
echo "Installation Completed."

