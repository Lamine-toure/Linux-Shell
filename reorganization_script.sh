#!/bin/bash

# Vérification des arguments
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <repo_name>"
    exit 1
fi

repo_name="$1"

# Vérification que le dossier source existe
if [ ! -d "$repo_name" ]; then
    echo "Erreur : le dossier '$repo_name' n'existe pas."
    exit 1
fi

script_name=$(basename "$0")

#Parcouriri de tous les fichiers .txt du dossier
for FILEPATH in "${repo_name}"/*.txt; do

    # Vérification qu'il y a bien des fichiers 
    [ -e "$FILEPATH" ] || continue

    filename=$(basename "$FILEPATH")

    # On retire l'extension .txt
    NAME_NO_EXT="${filename%.txt}"

    # Extraction du préfixe 
    prefix=$(echo "$NAME_NO_EXT" | cut -d'_' -f1)

    # Extraction de la partie date/heure
    datetime=$(echo "$NAME_NO_EXT" | cut -d'_' -f2)

    # Découpage de la date/heure en parties séparées par -
    year=$(echo   "$datetime" | cut -d'-' -f1)
    month=$(echo  "$datetime" | cut -d'-' -f2)
    day=$(echo    "$datetime" | cut -d'-' -f3)
    hour=$(echo   "$datetime" | cut -d'-' -f4)
    minute=$(echo "$datetime" | cut -d'-' -f5)
    SECOND=$(echo "$datetime" | cut -d'-' -f6)
    Milli=$(echo  "$datetime" | cut -d'-' -f7)

    # Construction du nouveau nom de fichier
    # minutesecondeMilliseconde sans séparateur
    new_filename="${minute}${second}${Milli}.dat"

    # Construction du chemin de destination
    DEST_DIR="root/${repo_name}/${prefix}/${year}/${month}/${day}/${hour}"

    # Création de l'arborescence de dossiers
    mkdir -p "$DEST_DIR"

    dest_file="${DEST_DIR}/${new_filename}"

    # Déplacement du fichier vers sa destination
    mv "$FILEPATH" "$dest_file"

    # Remplissage du fichier avec 3 lignes d'information
    echo "$filename"                     > "$dest_file"   
    echo "${repo_name}/${filename}"     >> "$dest_file"   
    echo "$script_name"                 >> "$dest_file"  

    # Modification des permissions
    chmod 600 "$dest_file"

    echo "Réorganisé : $filename  ->  $dest_file"
done

echo ""
echo "Réorganisation terminée !"
echo ""
echo "Structure créée :"
find root -type f | sort