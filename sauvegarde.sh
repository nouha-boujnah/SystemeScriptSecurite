#!/bin/bash

# Dossier à sauvegarder
SOURCE=~/Documents/Plateforme

# Dossier où mettre les sauvegardes
DESTINATION=~/Documents/sauvegardes

# Crée le dossier de sauvegardes s'il n'existe pas
mkdir -p $DESTINATION

# Nom de l'archive avec la date et l'heure
DATE=$(date +%Y-%m-%d_%H-%M-%S)
NOM_ARCHIVE="Plateforme_$DATE.tar.gz"

# Créer l'archive
tar -czf $DESTINATION/$NOM_ARCHIVE $SOURCE

# Écrire dans le fichier historique
echo "$DATE - Sauvegarde créée : $NOM_ARCHIVE" >> $DESTINATION/historique.log

echo "Sauvegarde terminée : $NOM_ARCHIVE"
