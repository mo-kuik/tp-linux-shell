#!/bin/bash

# Vérification de l'argument
if [ "$#" -ne 1 ]; then
  echo "Usage: $0 repo_name"
  exit 1
fi

repo=$1

# Supprime le / à la fin si l'utilisateur tape "repo_git/"
repo=${repo%/}

mkdir -p "root/$repo"

# Active nullglob pour éviter les erreurs si aucun fichier trouvé
shopt -s nullglob
files=($repo/*.txt)

# Vérifie qu'il y a bien des fichiers à traiter
if [ ${#files[@]} -eq 0 ]; then
  echo "Aucun fichier .txt trouvé dans $repo"
  exit 1
fi

# Parcours de tous les fichiers
for file in "${files[@]}"; do
  filename=$(basename "$file")
  echo "Traitement de : $filename"

  # Séparer prefix et datetime
  prefix=$(echo "$filename" | cut -d'_' -f1)
  datetime=$(echo "$filename" | cut -d'_' -f2 | cut -d'.' -f1)

  # Vérifie que datetime n’est pas vide
  if [ -z "$datetime" ]; then
    echo "Erreur : datetime vide pour le fichier $filename"
    continue
  fi

  # Extraire chaque composant de la date
  year=$(echo $datetime | cut -d'-' -f1)
  month=$(echo $datetime | cut -d'-' -f2)
  day=$(echo $datetime | cut -d'-' -f3)
  hour=$(echo $datetime | cut -d'-' -f4)
  minute=$(echo $datetime | cut -d'-' -f5)
  second=$(echo $datetime | cut -d'-' -f6)
  millisec=$(echo $datetime | cut -d'-' -f7)

  # Construire la structure de dossiers
  dest="root/$repo/$prefix/$year/$month/$day/$hour"
  mkdir -p "$dest"

  # Construire le nom du nouveau fichier
  newname="${minute}${second}${millisec}.dat"

  # Remplir le fichier avec 3 lignes
  echo "$filename" > "$dest/$newname"
  echo "$(realpath "$file")" >> "$dest/$newname"
  echo "creation_script.sh" >> "$dest/$newname"

  # Protéger l'accès au fichier
  chmod 600 "$dest/$newname"
done

