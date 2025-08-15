#!/bin/bash

# Kolory ANSI do Wofi
RED="\e[31m"
YELLOW="\e[33m"
GREEN="\e[32m"
BLUE="\e[34m"
RESET="\e[0m"

# Opcje menu z kolorami i ikonami
CHOICE=$(echo -e "${RED}⏻ Shutdown${RESET}\n${YELLOW} Reboot${RESET}\n${BLUE}💤 Suspend${RESET}\n${GREEN}🚪 Logout${RESET}" \
         | wofi -d -p "Power Menu")

# Usuwamy kody kolorów z wyboru
CHOICE_CLEAN=$(echo "$CHOICE" | sed 's/\x1b\[[0-9;]*m//g')

case "$CHOICE_CLEAN" in
    "⏻ Shutdown") systemctl poweroff ;;
    " Reboot")   systemctl reboot ;;
    "💤 Suspend")  systemctl suspend ;;
    "🚪 Logout")   hyprctl dispatch exit ;;
esac
