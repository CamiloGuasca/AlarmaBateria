#!/bin/bash
rutaBateria="/sys/class/power_supply/BAT0"

porPerMin=10
porPerMax=95

porBateria=$(cat ${rutaBateria}/capacity)
estadoBateria=$(cat ${rutaBateria}/status)

archDeVef="/tmp/class/bateria/BAT0"

if [[ "$estadoBateria" = "Discharging" && "$porBateria" -le "$porPerMin" && ! -f "$archDeVef" ]]; then

  mensaje="Alerta: Batería descargada (${porBateria}%). ¡Conecte el cargador!"
  rofi -e "$mensaje" &
  touch "$archDeVef"

elif [["$estadoBateria" = "Chargin" && "$porBateria" -ge "$porPerMax" && -f "$archDeVef" ]]; then

  mensaje="Alerta: Batería cargada (${porBateria}%). ¡Desconecte el cargador!"
  rofi -e "$mensaje" &
  rm "$archDeVef"
fi
