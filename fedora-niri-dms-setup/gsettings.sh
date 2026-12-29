#!/usr/bin/env bash
set -euo pipefail

# Системные шрифты, тема GTK и раскладки (без sudo)
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface accent-color 'yellow'
gsettings set org.gnome.desktop.interface font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.interface document-font-name 'JetBrains Mono 11'
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('xkb', 'ru')]"

# Альтернативный моноширинный шрифт: IBM Plex Mono (установлен пакетом или из fonts/)
# Чтобы сделать его основным, замените 'JetBrains Mono 11' на 'IBM Plex Mono 11' выше
# и в ~/.config/fontconfig/fonts.conf поменяйте порядок <prefer>.
