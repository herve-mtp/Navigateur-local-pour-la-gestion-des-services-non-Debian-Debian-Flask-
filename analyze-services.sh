#!/bin/bash

INPUT="services-non-debian.csv"
OUTPUT="services-non-debian-dirs.csv"

> "$OUTPUT"

tail -n +2 "$INPUT" | while read -r service_name; do
    service_file=$(systemctl show -p FragmentPath "$service_name" | cut -d= -f2)

    if [[ -f "$service_file" ]]; then
        echo "🔍 Traitement de $service_name --> $service_file"

        # On extrait tous les chemins absolus, et on filtre :
        # Extrait les chemins absolus
# Supprime les URLs, les simples "/"
dirs=$(grep -Eo '/[a-zA-Z0-9._/-]+' "$service_file" \
    | grep -vE '://|\.com|\.org|\.net' \
    | grep -vE '^/$' \
    | xargs -n1 dirname \
    | sort -u \
    | tr '\n' ':' \
    | sed 's/:$//' )





        # Retire l'extension .service du nom
        base_name="${service_name%.service}"

        echo "$base_name $dirs" >> "$OUTPUT"
    else
        echo "⚠️ Fichier introuvable pour $service_name" >&2
    fi
done

echo "✅ Fichier généré : $OUTPUT"
cat "$OUTPUT"
