#!/bin/bash
# Crea un backup comprimido de una carpeta y borra los antiguos.
# Uso: ./backup.sh CARPETA_ORIGEN [CARPETA_DESTINO]
set -euo pipefail

origen="${1:-}"
destino="${2:-$HOME/backups}"
dias=7

if [ ! -d "$origen" ]; then
    echo "Error: indica una carpeta que exista." >&2
    echo "Uso: $0 CARPETA_ORIGEN [CARPETA_DESTINO]" >&2
    exit 1
fi

mkdir -p "$destino"

nombre="$(basename "$origen")"
fecha="$(date +%Y-%m-%d_%H-%M-%S)"
archivo="$destino/${nombre}_${fecha}.tar.gz"

tar -czf "$archivo" -C "$(dirname "$origen")" "$nombre"
echo "Backup creado: $archivo"

# Borra solo los backups de esta carpeta con más de $dias días
find "$destino" -maxdepth 1 -type f -name "${nombre}_*.tar.gz" -mtime +"$dias" -print -delete
