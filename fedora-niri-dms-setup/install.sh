#!/usr/bin/env bash
# Перенос настроек Fedora + niri + DMS + Gruvbox Dark + Alacritty + шрифтов на другой ПК.
# Запуск: bash ~/fedora-niri-dms-setup/install.sh
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"

backup() {
    if [ -e "$1" ]; then
        cp -a "$1" "$1.bak.$TS"
    fi
}

install_file() {
    local rel="$1"
    local dst="$HOME/.config/$rel"
    mkdir -p "$(dirname "$dst")"
    backup "$dst"
    cp -a "$SRC/config/$rel" "$dst"
}

echo "==> Устанавливаем шрифты JetBrains Mono и IBM Plex Mono в ~/.local/share/fonts"
mkdir -p "$HOME/.local/share/fonts/JetBrainsMono" "$HOME/.local/share/fonts/IBMPlexMono"
cp -a "$SRC/fonts/JetBrainsMono/." "$HOME/.local/share/fonts/JetBrainsMono/"
cp -a "$SRC/fonts/IBMPlexMono/." "$HOME/.local/share/fonts/IBMPlexMono/"
fc-cache -f "$HOME/.local/share/fonts/JetBrainsMono" "$HOME/.local/share/fonts/IBMPlexMono"

echo "==> Копируем конфиги (старые версии сохраняются с суффиксом .bak.$TS)"
for rel in \
    niri/config.kdl \
    alacritty/alacritty.toml \
    alacritty/dank-theme.toml \
    ghostty/config \
    ghostty/themes/dankcolors \
    dms/firefox.css \
    dms/plugins.lock.json \
    gtk-3.0/gtk.css \
    gtk-3.0/dank-colors.css \
    gtk-4.0/gtk.css \
    gtk-4.0/dank-colors.css \
    fontconfig/fonts.conf
do
    install_file "$rel"
done

# settings.json содержит абсолютный путь customThemeFile -> ~/fedora-niri-dms-setup/... (efim)
install_file "dms/settings.json"
sed -i "s|/home/efim/|$HOME/|g" "$HOME/.config/dms/settings.json"

for f in "$SRC/config/niri/dms/"*.kdl; do
    install_file "niri/dms/$(basename "$f")"
done

for f in "$SRC/config/dms/themes/gruvboxMulti/"*; do
    install_file "dms/themes/gruvboxMulti/$(basename "$f")"
done

echo "==> Применяем системные настройки шрифтов, раскладок и Gruvbox Dark"
bash "$SRC/gsettings.sh"

if command -v niri >/dev/null 2>&1; then
    echo "==> Проверяем конфиг niri"
    niri validate -c "$HOME/.config/niri/config.kdl"
fi

if command -v dms >/dev/null 2>&1; then
    echo "==> Перезапускаем DMS"
    dms restart >/dev/null 2>&1 || systemctl --user restart dms.service || true
fi

if command -v dms-greeter >/dev/null 2>&1; then
    echo "==> Синхронизируем тему с DMS Greeter (если установлен)"
    dms-greeter sync -y || true
fi

echo "==> Готово. Откройте новый терминал (Super+T), чтобы применить шрифт и отступы."
