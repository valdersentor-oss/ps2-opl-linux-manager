#!/usr/bin/env bash
set -e

CONFIG_DIR="$HOME/.config/ps2-opl-manager"
CONFIG_FILE="$CONFIG_DIR/config"
BIN_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/applications"

echo "=========================================="
echo "   PS2 OPL Linux Manager - Installer"
echo "=========================================="
echo "Select language / Выберите язык:"
echo "  1) Русский (Russian)"
echo "  2) English"
read -p "Choice / Выбор [1-2]: " LANG_CHOICE

APP_LANG="ru"
[ "$LANG_CHOICE" == "2" ] && APP_LANG="en"

echo ""
if [ "$APP_LANG" == "ru" ]; then
    echo "Укажите путь для рабочей папки (куда будете кидать .iso/.chd и обложки)."
    read -p "Enter = путь по умолчанию [$HOME/ps2_auto]: " USER_WORK_DIR
USER_WORK_DIR="${USER_WORK_DIR%\"}"
USER_WORK_DIR="${USER_WORK_DIR#\"}"
USER_WORK_DIR="${USER_WORK_DIR%\'}"
USER_WORK_DIR="${USER_WORK_DIR#\'}"

else
    echo "Enter the path for your working directory (where you will put .iso/.chd and covers)."
    read -p "Enter = default [$HOME/ps2_auto]: " USER_WORK_DIR
USER_WORK_DIR="${USER_WORK_DIR%\"}"
USER_WORK_DIR="${USER_WORK_DIR#\"}"
USER_WORK_DIR="${USER_WORK_DIR%\'}"
USER_WORK_DIR="${USER_WORK_DIR#\'}"

fi

WORK_DIR="${USER_WORK_DIR:-$HOME/ps2_auto}"
WORK_DIR="${WORK_DIR/#\~/$HOME}"

mkdir -p "$WORK_DIR" "$CONFIG_DIR" "$BIN_DIR" "$APP_DIR"

cat << EOF > "$CONFIG_FILE"
APP_LANG="$APP_LANG"
WORK_DIR="$WORK_DIR"
EOF

echo ""
if [ "$APP_LANG" == "ru" ]; then
    echo "==> Проверяем и устанавливаем системные пакеты..."
else
    echo "==> Checking and installing required system packages..."
fi

MISSING=0
for cmd in python3 chdman bchunk kdialog; do
    command -v "$cmd" >/dev/null 2>&1 || MISSING=1
done
if ! command -v magick >/dev/null 2>&1 && ! command -v convert >/dev/null 2>&1; then
    MISSING=1
fi

if [ "$MISSING" -eq 1 ]; then
    if command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed --noconfirm python imagemagick mame-tools bchunk kdialog
    elif command -v apt >/dev/null 2>&1; then
        sudo apt update && sudo apt install -y python3 imagemagick mame-tools bchunk kdialog
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y python3 ImageMagick mame-tools bchunk kdialog
    elif command -v zypper >/dev/null 2>&1; then
        sudo zypper install -y python3 ImageMagick mame-tools bchunk kdialog
    else
        if [ "$APP_LANG" == "ru" ]; then
            echo "[!] Неизвестный пакетный менеджер. Установите вручную: python3, imagemagick, mame-tools, bchunk, kdialog"
        else
            echo "[!] Unknown package manager. Install manually: python3, imagemagick, mame-tools, bchunk, kdialog"
        fi
    fi
else
    if [ "$APP_LANG" == "ru" ]; then
        echo "  [OK] Все зависимости уже установлены!"
    else
        echo "  [OK] All dependencies are already installed!"
    fi
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/ps2-opl" "$BIN_DIR/ps2-opl"
cp "$SCRIPT_DIR/ps2-opl-gui" "$BIN_DIR/ps2-opl-gui"
chmod +x "$BIN_DIR/ps2-opl" "$BIN_DIR/ps2-opl-gui"

cat << EOF > "$APP_DIR/ps2-opl-manager.desktop"
[Desktop Entry]
Name=PS2 OPL Manager
Name[ru]=PS2 OPL Менеджер
Comment=Install PS2 ISO/CHD games and artwork to USB for Open PS2 Loader
Comment[ru]=Установка игр PS2 (ISO/CHD) и обложек на флешку для OPL
Exec=$BIN_DIR/ps2-opl-gui
Icon=media-optical
Terminal=false
Type=Application
Categories=Game;Utility;
EOF

echo ""
if [ "$APP_LANG" == "ru" ]; then
    echo "=========================================="
    echo "УСТАНОВКА ЗАВЕРШЕНА!"
    echo "Рабочая папка: $WORK_DIR"
    echo "Консольный запуск: ps2-opl"
    echo "Графический запуск: ps2-opl-gui (или «PS2 OPL Менеджер» в меню)"
    echo "=========================================="
else
    echo "=========================================="
    echo "INSTALLATION COMPLETE!"
    echo "Working directory: $WORK_DIR"
    echo "CLI command: ps2-opl"
    echo "GUI command: ps2-opl-gui (or 'PS2 OPL Manager' in app menu)"
    echo "=========================================="
fi
