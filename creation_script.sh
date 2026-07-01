#!/bin/bash

#Vérification des arguments
if [ $# -ne 4 ]; then
    echo "Usage: $0 <repo_name> <prefix> <N> <M>"
    exit 1
fi

# Récupération des arguments dans des variables 
repo_name=$1
prefix=$2
N=$3
M=$4

mkdir -p "$repo_name"
echo "Dossier '$repo_name' créé (ou déjà existant)."

i=1
while [ "$i" -le "$N" ]; do
    year=$(date +%Y)
    month=$(date +%m)
    day=$(date +%d)
    hour=$(date +%H)
    minute=$(date +%M)
    seconde=$(date +%S)
    milliseconde=$(date +%3N)

    filename="${prefix}_${year}-${month}-${day}-${hour}-${minute}-${seconde}-${milliseconde}.txt"

    touch "${repo_name}/${filename}"
    echo "Fichier créé : ${repo_name}/${filename}"

    sleep $(echo "scale=3; $M / 1000" | bc)

    i=$((i + 1))
done

echo ""
echo "Terminé ! $N fichiers créés dans '$repo_name'."