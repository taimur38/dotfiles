#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$1"

    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ]; then
        rm "$dst"
    elif [ -e "$dst" ]; then
        echo "BACKUP: $dst -> ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi

    ln -s "$src" "$dst"
    echo "LINK:   $dst -> $src"
}

# Shell & git
link .zshrc
link .gitconfig
link .Xresources
link .icons/default/index.theme

# i3 + polybar
link .config/i3/config
link .config/i3/polybar.sh

# polybar
link .config/polybar/config.ini

# picom
link .config/picom/picom.conf

# rofi
link .config/rofi/config.rasi
link .config/rofi/gruvbox.rasi

# dunst
link .config/dunst/dunstrc

# kitty
link .config/kitty/kitty.conf

# darkman
link .config/darkman/config.yaml
link .config/xdg-desktop-portal/portals.conf
link .config/xsettingsd/xsettingsd.conf

# darkman scripts
for f in "$DOTFILES"/.local/share/dark-mode.d/*; do
    link ".local/share/dark-mode.d/$(basename "$f")"
done
for f in "$DOTFILES"/.local/share/light-mode.d/*; do
    link ".local/share/light-mode.d/$(basename "$f")"
done

# chrome
link .config/chrome-flags.conf

# screen layouts
for f in "$DOTFILES"/.screenlayout/*.sh; do
    link ".screenlayout/$(basename "$f")"
done

echo ""
echo "Done! All dotfiles are symlinked."
