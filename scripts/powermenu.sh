#!/bin/bash

choose=$(echo -e " Éteindre\n󰑐 Redémarrer\n󰒲 Veille\n Quitter DWM" | dmenu -i -p "Action :")

case "$choose" in
    " Éteindre") sudo poweroff ;;
    "󰑐 Redémarrer") sudo reboot ;;
    "󰒲 Veille") systemctl suspend ;;
    " Quitter DWM") killall dwm ;;
    *) exit 1 ;;
esac
