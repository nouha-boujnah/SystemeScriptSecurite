#!/bin/bash

echo "=== Installation des dépendances web ==="

echo "--- Installation Apache ---"
sudo apt install apache2 -y

echo "--- Installation MariaDB ---"
sudo apt install mariadb-server -y

echo "--- Installation phpMyAdmin ---"
sudo apt install phpmyadmin -y

echo "--- Installation Node.js et npm ---"
sudo apt install nodejs npm -y

echo "--- Installation Git ---"
sudo apt install git -y

echo ""
echo "=== Toutes les dépendances sont installées ! ==="
echo "Versions installées :"
apache2 -v
mysql --version
node -v
npm -v
git --version
