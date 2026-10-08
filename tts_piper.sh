#!/bin/bash

while true; do
    read -p "Escribe texto (Ctrl+C para salir): " texto
    spd-say "$texto"
done
