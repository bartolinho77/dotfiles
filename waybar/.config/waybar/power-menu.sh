#!/bin/bash

# Power menu w Catppuccin Mocha
CHOICE=$(echo -e \
"<span foreground='#f38ba8'>⏻  Shutdown</span>\n\
<span foreground='#f9e2af'>  Reboot</span>\n\
<span foreground='#89b4fa'>💤 Suspend</span>\n\
<span foreground='#a6e3a1'>🚪 Logout</span>" \
| wofi -d -i -l 3 -W 250 -H 250 -x -50 --cache-file=/dev/null --allow-markup -p "Power Menu")
# wofi options:
# -i case insensitive search
# -d - run as dmenu (stdin stdout used)
# -W width
# -H height
# -x xoffset
# -m --allow-markup
# -l location on screen
# -p prompt

# Jeśli anulowano menu — wyjście
[ -z "$CHOICE" ] && exit 0

# Czyścimy $CHOICE z pango markup
CLEAN_CHOICE=$(echo $CHOICE | sed -E 's/((<span[^>]*>\S?\s*)|(<\/span>))//g')

# Obsługa wyboru
case "$CLEAN_CHOICE" in
    "Shutdown") systemctl poweroff ;;
    "Reboot")   systemctl reboot ;;
    "Suspend")  systemctl suspend ;;
    "Logout")   hyprctl dispatch exit ;;
esac
