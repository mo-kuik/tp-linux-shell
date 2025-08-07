#!/bin/bash

# On vérifie qu'on a bien 3 arguments : prefix, N, M
if [ "$#" -ne 4 ]; then
  echo "Usage: $0 repo_name prefix N M"
  exit 1
fi

namex=$1
prefix=$2
N=$3
M=$4

# Création du dossier repo_prefix
repo_name="repo_${prefix}"
mkdir -p "${namex}"

# Création des fichiers
for ((i=0; i<N; i++)); do
  # Récupération date formatée avec millisecondes (3 chiffres)
  datetime=$(date +%Y-%m-%d-%H-%M-%S-%3N)
  filename="${prefix}_${datetime}.txt"
  touch "${namex}/${filename}"

  # Pause entre les fichiers
  sleep_time=$(echo "$M / 1000" | bc -l)
  sleep "$sleep_time"
done

