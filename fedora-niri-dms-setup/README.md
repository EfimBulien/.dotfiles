# Переносимые настройки Fedora + niri + DMS + Alacritty

Папка содержит все настройки, сделанные на этой системе, и шрифт **JetBrains Mono**.
Ничего устанавливать через `sudo` не требуется: шрифт ставится в `~/.local/share/fonts`.

## Что внутри

- `config/niri/config.kdl` — бинды, подключение всех `dms/*.kdl`, переключатель языка `Alt+Shift`, рамка в цвет темы.
- `config/niri/dms/*.kdl` — сгенерированные DMS файлы (цвета, отступы, курсор, правила окон и т.д.).
- `config/alacritty/alacritty.toml` — шрифт `JetBrainsMono Nerd Font Mono` (Regular), отступы `12px`, копирование/вставка `Ctrl+Shift+C/V`.
- `config/alacritty/dank-theme.toml` — текущая тема терминала (DMS перегенерирует её при смене темы).
- `config/ghostty/config` + `config/ghostty/themes/dankcolors` — **альтернатива Alacritty**: тот же шрифт, отступы, горячие клавиши и тема DMS.

> Примечание по шрифту: в Alacritty/Ghostty указан `JetBrainsMono Nerd Font Mono`. В папке `fonts/` лежит обычный JetBrains Mono 2.304 (его ставит `install.sh`). Если Nerd-версия не установлена на целевой системе, поставьте её отдельно или поменяйте `font.normal.family` (Alacritty) / `font-family` (Ghostty) на `JetBrains Mono`.
- `config/dms/settings.json`, `firefox.css`, `plugins.lock.json` — настройки DMS, включая шрифты интерфейса.
- `config/gtk-3.0/`, `config/gtk-4.0/` — CSS-тема GTK от DMS.
- `config/fontconfig/fonts.conf` — делает JetBrains Mono шрифтом по умолчанию для системы.
- `fonts/JetBrainsMono/*.ttf` — шрифт JetBrains Mono 2.304 (static + variable).
- `gsettings.sh` — системные шрифты и раскладки `us,ru` через gsettings.
- `install.sh` — установщик с бэкапами существующих файлов.

## Как перенести на другой ПК с Fedora

1. Скопируйте всю папку `fedora-niri-dms-setup` в домашнюю папку пользователя (`~`).
2. Убедитесь, что там уже стоят `niri`, `dms`, `alacritty` (или `ghostty`), `wl-clipboard`, `matugen` (обычно всё это ставится вместе с DMS).
3. Выполните:

```bash
bash ~/fedora-niri-dms-setup/install.sh
```

Скрипт сделает бэкапы текущих конфигов (`*.bak.<дата>`), скопирует новые, обновит кэш шрифтов, применит gsettings, проверит `niri validate` и перезапустит DMS. Niri подхватит конфиг автоматически; терминал нужно открыть заново (`Super+T`).

## Горячие клавиши

| Клавиши | Действие |
| --- | --- |
| `Super+D` / `Super+Space` | Лаунчер DMS Spotlight (в теме системы) |
| `Super+V` | Менеджер буфера обмена DMS (история + вставка кликом) |
| `Super+T` | Терминал Alacritty (при желании замените в `config.kdl` на `"ghostty"`) |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | Копировать / вставить в терминале |
| `Super+Shift+T` | Сделать окно плавающим |
| `Alt+Shift` | Переключить язык US ⇄ RU |
| `Super+Shift+Slash` | Список горячих клавиш |

> Примечание: `config/niri/dms/*.kdl` и `config/alacritty/dank-theme.toml` DMS перегенерирует сам при смене темы/мониторов — это нормально.

## История установки пакетов (из истории этой системы)

Ниже — фактическая последовательность (по `dnf history` и `~/.bash_history`), очищенная от опечаток/служебных команд.

### 1. Обновление системы
```bash
sudo dnf upgrade --refresh --disablerepo=fedora-cisco-openh264
sudo reboot
```

### 2. Niri + базовые зависимости (сначала пробовали вместе с Noctalia)
```bash
sudo dnf copr enable yalter/niri
sudo dnf copr enable zhangyi6324/noctalia-shell
sudo dnf install niri noctalia xwayland-satellite
sudo dnf install micro
```
Транзакция `dnf install niri noctalia xwayland-satellite` (2026-12-24) также подтянула: `alacritty`, `fuzzel`, `swaylock`, `waybar`, `xrandr`, `ddcutil`, `libqalculate`, `playerctl` и др. зависимости.

Создание конфига niri:
```bash
mkdir -p ~/.config/niri
cp /usr/share/doc/niri/default-config.kdl ~/.config/niri/config.kdl   # или /etc/niri/config.kdl
micro ~/.config/niri/config.kdl
niri validate
```

### 3. Отказ от Noctalia, переход на DMS
```bash
sudo dnf remove noctalia
sudo dnf autoremove
rm -rf ~/.config/noctalia ~/.cache/noctalia
```

### 4. Установка DMS (DankMaterialShell)
```bash
sudo dnf copr enable avengemedia/dms-git
sudo dnf install dms
systemctl --user enable niri.service dms
sudo reboot
```
Транзакция `dnf install dms` (2026-12-24) подтянула: `dms-cli`, `quickshell-git`, `matugen`, `danksearch`, `cava`, `qt6-qtmultimedia`, `qt6-qtquick3d` и связанные Qt6-пакеты (с откатом части уже установленных Qt6 до совместимых версий).

### 5. Доп. пакеты
```bash
sudo dnf install fastfetch
sudo dnf install nodejs
sudo npm install -g @opencode/cli
```

### 6. Последующее обновление
```bash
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

> Примечание: JetBrains Mono в этой папке установлен вручную в `~/.local/share/fonts` (без пакета dnf), а для Alacritty в конфиге сейчас указан `JetBrainsMono Nerd Font Mono` — при необходимости установите Nerd-вариант отдельно.
