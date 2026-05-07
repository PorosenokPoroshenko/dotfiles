#!/bin/bash

# Скрипт для установки dotfiles на новый компьютер (Fedora)

DOTFILES_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

echo "Установка dotfiles из $DOTFILES_DIR..."

# Создаем папки, если их нет
mkdir -p ~/.config

# Функция для создания ссылок
link_file() {
    local src=$1
    local dest=$2
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "Бекап существующего файла: $dest -> $dest.bak"
        mv "$dest" "$dest.bak"
    fi
    echo "Создание ссылки: $dest -> $src"
    ln -sf "$src" "$dest"
}

# Ссылки для домашних файлов
link_file "$DOTFILES_DIR/home/zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/home/bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/home/gitconfig" "$HOME/.gitconfig"

# Ссылки для конфигов в .config
link_file "$DOTFILES_DIR/config/nvim" "$HOME/.config/nvim"
link_file "$DOTFILES_DIR/config/alacritty" "$HOME/.config/alacritty"
link_file "$DOTFILES_DIR/config/zellij" "$HOME/.config/zellij"

echo "Готово! Не забудьте установить zsh, neovim, alacritty и zellij."
