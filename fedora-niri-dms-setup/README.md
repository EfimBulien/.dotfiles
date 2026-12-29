# Переносимые настройки Fedora + niri + DMS + Gruvbox Dark

Папка содержит все настройки этой системы: **niri**, **DMS**, **DMS Greeter**, **Dux Files**,
оформление **Gruvbox Dark**, терминалы **Alacritty / Ghostty**, шрифты **JetBrains Mono** и
альтернативный **IBM Plex Mono**. Шрифты ставятся в `~/.local/share/fonts` без `sudo`.

## Что внутри

- `config/niri/config.kdl` — бинды, подключение всех `dms/*.kdl`, переключатель языка `Alt+Shift`,
  рамка в цвет темы, `spawn-at-startup "lxpolkit"` (агент polkit вместо GNOME Shell).
- `config/niri/dms/*.kdl` — сгенерированные DMS файлы (цвета Gruvbox, отступы, курсор, правила окон).
- `config/dms/settings.json` — DMS: тема реестра `gruvboxMulti` (`classic-medium-dark`, акцент `yellow`),
  тёмный режим, шрифты интерфейса `JetBrains Mono`.
- `config/dms/themes/gruvboxMulti/theme.json` — файл темы из официального реестра DMS.
- `config/dms/firefox.css`, `config/dms/plugins.lock.json` — CSS для Firefox и закреплённые плагины.
- `config/alacritty/alacritty.toml` — шрифт `JetBrainsMono Nerd Font Mono` (Regular), отступы `12px`,
  копирование/вставка `Ctrl+Shift+C/V`, импорт `dank-theme.toml`.
- `config/alacritty/dank-theme.toml` — палитра, сгенерированная DMS/Matugen (Alacritty подстраивается под тему системы).
- `config/ghostty/config` + `config/ghostty/themes/dankcolors` — **альтернатива Alacritty**:
  тот же шрифт, отступы, горячие клавиши, тема `dankcolors` (DMS перегенерирует).
- `config/gtk-3.0/`, `config/gtk-4.0/` — CSS-тема GTK от DMS/Matugen в цветах Gruvbox.
- `config/fontconfig/fonts.conf` — JetBrains Mono по умолчанию, **IBM Plex Mono** как альтернатива
  в списке `monospace`.
- `fonts/JetBrainsMono/*.ttf` — JetBrains Mono 2.304 (static + variable).
- `fonts/IBMPlexMono/*.otf` — IBM Plex Mono 16 начертаний + лицензия.
- `gsettings.sh` — тёмная схема, `adw-gtk3-dark`, акцент `yellow`, шрифты, раскладки `us,ru`.
- `install.sh` — установщик с бэкапами существующих файлов и синхронизацией DMS Greeter.

> Примечание по шрифту: в Alacritty/Ghostty указан `JetBrainsMono Nerd Font Mono`. В папке `fonts/`
> лежит обычный JetBrains Mono 2.304 и IBM Plex Mono (без Nerd-глифов). Если Nerd-версия не
> установлена, DMS/fontconfig подставят `JetBrains Mono`, либо укажите `IBM Plex Mono` вручную:
> `font.normal.family` в Alacritty, `font-family` в Ghostty,
> `fontFamily`/`monoFontFamily`/`displayFontFamily` в `dms/settings.json`.

## DMS Greeter (главный экран входа, greetd вместо GDM)

Установлены `dms-greeter`, `dux-qt-runtime` (runtime для Qt UI гретера),
`greetd`. После установки:

```bash
dms-greeter enable      # /etc/greetd/config.toml -> /usr/bin/dms-greeter --command niri
dms-greeter sync        # настройки DMS/Matugen/Gruvbox -> /var/cache/dms-greeter
# в системе: display-manager.service -> greetd.service (gdm отключён)
```

Синхронные файлы (вручную созданы, т.к. `dms-greeter sync` не прошёл из-за
ограничения polkit):

- `/var/cache/dms-greeter/` — симлинки `settings.json` → `~/.config/dms/settings.json`,
  `session.json` → `~/.local/state/dms/session.json`,
  `colors.json` → `~/.cache/dms/dms-colors.json`, `video-wallpaper` → `~/.cache/dms/video-wallpaper`
- `/var/cache/dms-greeter/users/efim/` — та же структура для пользователя efim
- `/etc/greetd/niri/config.kdl` и `/etc/greetd/niri_overrides.kdl` — X11/XKB-настройки greeter
  (в `niri_overrides.kdl`: layout `us,ru`, options `grp:alt_shift_toggle`)

Полный бэкап: `dms-greeter status` → «All checks passed!». После изменения темы
или шрифтов нужно снова выполнить `dms-greeter sync` (или заменить symlinks выше).

## Как перенести на другой ПК с Fedora

1. Скопируйте папку `fedora-niri-dms-setup` в домашнюю папку пользователя (`~`).
2. Установите пакеты (COPR-репозитории см. ниже):
   ```bash
   sudo dnf copr enable yalter/niri
   sudo dnf copr enable avengemedia/dms-git
   sudo dnf copr enable duxlabs/dux-repo
   sudo dnf install niri dms alacritty wl-clipboard matugen dms-greeter dux-files \
     dux-qt-runtime ibm-plex-mono-fonts adw-gtk3-theme lxpolkit
   ```
   > `dux-qt-runtime` обязателен: без `libdux-qt-runtime.so.0` DMS Greeter сразу завершается,
   > и на tty1 остаётся чёрный экран.
3. Выполните:
   ```bash
   bash ~/fedora-niri-dms-setup/install.sh
   ```

Скрипт сделает бэкапы (`*.bak.<дата>`), скопирует конфиги и шрифты, обновит кэш шрифтов,
применит gsettings, проверит `niri validate`, перезапустит DMS и синхронизирует тему с DMS Greeter.
Терминал нужно открыть заново (`Super+T`). Для смены экрана входа на DMS Greeter один раз
выполните `dms-greeter enable` и перезагрузитесь.

## Горячие клавиши

| Клавиши | Действие |
| --- | --- |
| `Super+D` / `Super+Space` | Лаунчер DMS Spotlight (в теме системы) |
| `Super+V` | Менеджер буфера обмена DMS |
| `Super+T` | Терминал Alacritty (при желании замените в `config.kdl` на `"ghostty"`) |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | Копировать / вставить в терминале |
| `Super+Shift+T` | Сделать окно плавающим |
| `Alt+Shift` | Переключить язык US ⇄ RU |
| `Super+Shift+Slash` | Список горячих клавиш |

> Примечание: `config/niri/dms/*.kdl`, `config/alacritty/dank-theme.toml`, GTK CSS и `firefox.css`
> DMS перегенерирует сам при смене темы/мониторов — это нормально.

## История установки пакетов

### 1. Обновление системы
```bash
sudo dnf upgrade --refresh --disablerepo=fedora-cisco-openh264
sudo reboot
```

### 2. Niri + базовые зависимости
```bash
sudo dnf copr enable yalter/niri
sudo dnf install niri xwayland-satellite micro
```

### 3. DMS (DankMaterialShell)
```bash
sudo dnf copr enable avengemedia/dms-git
sudo dnf install dms
systemctl --user enable niri.service dms
```

### 4. DMS Greeter, Dux Files, IBM Plex Mono, Gruvbox Dark, удаление GNOME
```bash
sudo dnf copr enable duxlabs/dux-repo
sudo dnf install dms-greeter dux-files dux-qt-runtime ibm-plex-mono-fonts adw-gtk3-theme lxpolkit
dms-greeter enable
dms-greeter sync
# Тема Gruvbox Dark из официального реестра DMS:
dms ipc call themes.install '{"name":"gruvboxMulti"}'
# Затем в DMS Settings → Themes: Gruvbox Multi, Classic Medium Dark, Yellow, Dark
# либо скопируйте config/dms/settings.json и config/dms/themes/gruvboxMulti
# Удаление GNOME (включая gdm, gnome-shell, gnome-software, nautilus, xdg-desktop-portal-gnome):
sudo dnf remove --no-autoremove --setopt=protected_packages= $(rpm -qa | grep -iE '^(gnome-|gdm-|nautilus|xdg-desktop-portal-gnome)')
sudo systemctl disable gdm
sudo systemctl enable greetd
sudo reboot
```

### 5. Доп. пакеты
```bash
sudo dnf install fastfetch nodejs
sudo npm install -g @opencode/cli
sudo dnf update --exclude=mozilla-openh264*
```

### Сводка dnf history (по сути)
| # | Действие |
| --- | --- |
| 4 | `dnf upgrade --refresh --disablerepo=fedora-cisco-openh264` |
| 5 | `dnf install niri noctalia xwayland-satellite` |
| 6 | `dnf install micro` |
| 7 | `dnf remove noctalia` |
| 8 | `dnf autoremove` |
| 9 | `dnf install dms` |
| 10 | `dnf install fastfetch` |
| 11 | `dnf install nodejs` |
| 12 | `dnf update --exclude=mozilla-openh264*` |
