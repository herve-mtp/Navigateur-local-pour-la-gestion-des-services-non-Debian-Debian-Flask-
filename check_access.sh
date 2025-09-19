#!/bin/bash

POLICY_FILE="services-non-debian-dirs.csv"

# Couleurs ANSI pour la sortie console (tu peux enlever si affichage dans Flask)
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color  

declare -A policy

# Lecture du fichier policy (pas d'entête à sauter ici)
while read -r service paths; do
    policy["$service"]="$paths"
done < "$POLICY_FILE"

is_authorized() {
    local file="$1"
    local allowed_paths="$2"
    IFS=':' read -ra paths_array <<< "$allowed_paths"
    for path in "${paths_array[@]}"; do
        # On ajoute un slash final si manquant pour éviter les faux positifs
        [[ "$path" != */ ]] && path="$path/"
        [[ "$file" == "$path"* ]] && return 0
    done
    return 1
}

echo "<pre style='font-family: monospace;'>"

for proc in "${!policy[@]}"; do
    allowed_paths="${policy[$proc]}"

    echo -e "<span style='color: cyan;'>Processus:</span> $proc"
    echo -e "<span style='color: orange;'>Chemins autorisés:</span> $allowed_paths"

    pid=""

    # lsof pour le nom de processus (= service)
    lsof -c "$proc" -Fn 2>/dev/null | while read -r line; do
        case "${line:0:1}" in
            p) 
                pid="${line:1}"
                ;;
            n)
                file="${line:1}"
                # On vérifie si le fichier ouvert est dans un chemin autorisé
                if is_authorized "$file" "$allowed_paths"; then
                    echo -e "<span style='color: green;'>OK</span> : Le processus <span style='color: green;'>$proc</span> (PID <span style='color: green;'>$pid</span>) accède au fichier autorisé : <span style='color: green;'>$file</span>"
                else
                    echo -e "<span style='color: red;'>ALERTE</span> : Le processus <span style='color: red;'>$proc</span> (PID <span style='color: red;'>$pid</span>) accède à un fichier non autorisé : <span style='color: red;'>$file</span>"
                fi
                ;;
        esac
    done
    echo
done

echo "</pre>"
