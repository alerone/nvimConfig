#!/usr/bin/env bash
# Instala en Linux la fuente del gatito de la statusline (solo para el usuario actual)
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fonts="${XDG_DATA_HOME:-$HOME/.local/share}/fonts"

if ! command -v fc-cache >/dev/null; then
    echo "Falta fontconfig. En Debian/Ubuntu: sudo apt install fontconfig" >&2
    exit 1
fi

mkdir -p "$fonts"
install -m 644 "$repo/terminal/kitty-font/KittyStatusline.ttf" "$fonts/"
fc-cache -f "$fonts"

if [ -z "$(fc-list "Kitty Statusline")" ]; then
    echo "La fuente se ha copiado a $fonts, pero fontconfig no la encuentra" >&2
    exit 1
fi

echo "Fuente instalada en $fonts"
if grep -qi microsoft /proc/version 2>/dev/null; then
    echo "Estás en WSL: el terminal usa las fuentes de Windows, así que instálala también allí."
    echo "Los pasos están en terminal/kitty-font/README.md"
else
    echo "Cierra todas las ventanas del terminal y ábrelo de nuevo. Debería salir un gatito aquí:"
    printf '\xf4\x8c\xa9\xb0\xf4\x8c\xa9\xb1\n'
fi
