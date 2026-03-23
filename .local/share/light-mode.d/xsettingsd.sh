#!/bin/bash
sed -i 's/^Net\/ThemeName.*/Net\/ThemeName "Colloid-Gruvbox"/' ~/.config/xsettingsd/xsettingsd.conf
pkill -HUP xsettingsd
