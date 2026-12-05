# PS2 OPL Linux Manager

[English](#english) | [Русский](#русский)

---

## Русский

Полностью открытый инструмент с консольным (`ps2-opl`) и графическим (`ps2-opl-gui`) интерфейсами для автоматической подготовки и переноса игр PlayStation 2 (`.iso` и `.chd`) на USB-накопители под **Open PS2 Loader (OPL)** в Linux.

### Возможности
- **Нативный Python-движок нарезки (> 4 ГБ):** Режет тяжелые DVD5/DVD9-образы (включая нестандартные фанатские переводы) на части по 1 ГБ с расчетом CRC32-хеша и обновлением каталога `ul.cfg` без зависимости от стороннего `iso2opl` или Wine.
- **Поддержка `.chd` (CD и DVD):** Автоматически определяет тип диска внутри `.chd` (ранний PS2 CD или обычный DVD), распаковывает через `chdman` и раскладывает по папкам `CD` или `DVD`.
- **Автопоиск ID игры и USB-флешек:** Сам достает заводской код диска (`SLUS` / `SLES` / `SCUS` / `SCES`) из образа, находит все подключенные USB-накопители через `lsblk` (работает в Arch, Ubuntu, Fedora и др.) и проверяет свободное место до начала записи.
- **Генерация обложек и фонов (`ART`):** Автоматически конвертирует `.jpg`, `.png` и `.webp` в точные разрешения OPL (`140x200` для `_COV.jpg` и `640x480` для `_BG.jpg`).
- **Защита от дублей и пакетный режим:** Обновляет существующую запись в `ul.cfg` при перезаписи игры, поддерживает пакетную установку нескольких игр сразу и безопасно очищает рабочую папку после проверки записи.

### Быстрая установка
```bash
git clone https://github.com/valdersentor-oss/ps2-opl-linux-manager.git
cd ps2-opl-linux-manager
chmod +x install.sh
./install.sh
```
Установщик предложит выбрать язык (**RUS / ENG**), укажет или создаст рабочую папку, автоматически установит недостающие системные пакеты (`python3`, `imagemagick`, `mame-tools`, `bchunk`, `kdialog`) и добавит ярлык в меню приложений.

---

## English

A free, open-source CLI (`ps2-opl`) and KDE GUI (`ps2-opl-gui`) tool for Linux to automatically prepare, split, and transfer PlayStation 2 (`.iso` and `.chd`) games and cover art to USB drives for **Open PS2 Loader (OPL)**.

### Features
- **Native Python Splitting Engine (> 4 GB):** Splits large DVD5/DVD9 images (including custom patched/translated ISOs) into 1 GB chunks with OPL CRC32 hashing and `ul.cfg` management — zero dependency on `iso2opl` or Wine.
- **Full `.chd` Support (CD & DVD):** Automatically detects PS2 CD vs. DVD images inside `.chd` archives, extracts them via `chdman`, and places them into `CD` or `DVD` folders.
- **Auto Game ID & USB Drive Detection:** Extracts the disc serial (`SLUS`/`SLES`/`SCUS`/`SCES`), detects mounted USB drives via `lsblk` across all Linux distros, and checks free space before writing.
- **Cover & Background Art Generator (`ART`):** Automatically resizes `.jpg`, `.png`, and `.webp` images into OPL formats (`140x200` for `_COV.jpg` and `640x480` for `_BG.jpg`).
- **Duplicate Protection & Batch Mode:** Prevents duplicate entries in `ul.cfg`, supports batch installation of multiple games, and cleans up source files only after verifying successful writes.

### Quick Install
```bash
git clone https://github.com/valdersentor-oss/ps2-opl-linux-manager.git
cd ps2-opl-linux-manager
chmod +x install.sh
./install.sh
```
The interactive installer lets you choose your language (**RUS / ENG**), sets up your working folder, installs required dependencies (`python3`, `imagemagick`, `mame-tools`, `bchunk`, `kdialog`), and creates a desktop application shortcut.

## License
Distributed under the **MIT License**. See `LICENSE` for more information.
