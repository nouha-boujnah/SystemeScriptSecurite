#!/bin/bash

echo "=== Vérification des mises à jour ==="
sudo apt update

echo ""
echo "=== Mises à jour disponibles ==="
sudo apt list --upgradable 2>/dev/null

echo ""
read -p "Voulez-vous installer les mises à jour ? (o/n) : " REPONSE

if [ "$REPONSE" = "o" ]; then
    echo "Installation en cours..."
    sudo apt upgrade -y
    echo "Mises à jour installées !"
else
    echo "Mises à jour annulées."
fi
