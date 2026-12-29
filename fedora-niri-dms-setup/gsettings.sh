#!/usr/bin/env bash
set -euo pipefail

# Системные шрифты и раскладки (без sudo)
gsettings set org.gnome.desktop.interface font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.interface document-font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('xkb', 'ru')]"
