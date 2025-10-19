#!/bin/bash
rutaBateria="/sys/class/power_supply/BAT0"

porPerMin=100
porPerMax=95

porBateria=$(cat ${rutaBateria}/capacity)
estadoBateria=$(cat ${rutaBateria}/status)

archDeVef="/tmp/class/bateria/BAT0"

if [[ "$estadoBateria" = "Discharging" && "$porBateria" -le "$porPerMin" && ! -f "$archDeVef" ]];
then

  echo "Bateria descargada"
  touch "$archDeVef"

fi
