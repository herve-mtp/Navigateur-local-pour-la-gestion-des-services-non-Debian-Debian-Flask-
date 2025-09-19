#!/bin/bash

OUTPUT="services-non-debian.csv"
echo "ServiceName" > "$OUTPUT"

find /etc/systemd/system /lib/systemd/system -name '*.service' | while read -r file; do
    if ! dpkg -S "$file" &>/dev/null; then
        # Récupérer le nom du fichier sans chemin
        svc_name=$(basename "$file")
        echo "$svc_name" >> "$OUTPUT"
    fi
done

echo "Fichier généré : $OUTPUT"
