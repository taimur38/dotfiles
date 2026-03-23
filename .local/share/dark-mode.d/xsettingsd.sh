#!/bin/bash
sed -i 's/^Net\/ThemeName.*/Net\/ThemeName "Colloid-Dark-Gruvbox"/' ~/.config/xsettingsd/xsettingsd.conf
pkill -HUP xsettingsd
