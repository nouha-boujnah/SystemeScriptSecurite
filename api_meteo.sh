#!/bin/bash

LOG=/home/x/Documents/api.log
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "[$DATE] Requête envoyée à l'API météo" >> $LOG

REPONSE=$(curl -s --max-time 10 "https://wttr.in/Cannes?format=3")

if [ $? -eq 0 ]; then
    echo "[$DATE] Réponse reçue : $REPONSE" >> $LOG
    echo "Météo à Cannes : $REPONSE"
else
    echo "[$DATE] ERREUR : impossible de contacter l'API" >> $LOG
    echo "Erreur de connexion"
fi
