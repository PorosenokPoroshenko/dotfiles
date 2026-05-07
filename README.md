# My Dotfiles

Мои настройки для терминала, Neovim и других инструментов.

## Что внутри
- **Zsh/Bash**: Конфиги оболочек.
- **Neovim**: Основной редактор.
- **Alacritty**: Терминал.
- **Zellij**: Мультиплексор терминала.
- **Git**: Глобальные настройки.

## Установка на новом компьютере (Fedora)

1. Установите необходимые пакеты:
   ```bash
   sudo dnf install zsh neovim alacritty zellij git
   ```

2. Клонируйте репозиторий:
   ```bash
   git clone <ваш_repo_url> ~/dotfiles
   ```

3. Запустите скрипт установки:
   ```bash
   cd ~/dotfiles
   chmod +x install.sh
   ./install.sh
   ```

## Список установленных пакетов
Список ваших пакетов на момент создания бэкапа сохранен в `packages_list.txt`.
