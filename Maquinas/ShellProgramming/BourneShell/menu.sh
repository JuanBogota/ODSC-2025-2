#!/bin/bash
while true; do
    clear
    echo "---- MENU ----"
    echo "1. Hello World"
    echo "2. Contar líneas"
    echo "3. Buscar palabra"
    echo "4. Terminar"
    read -p "Seleccione una opción: " opcion

    case $opcion in
        1) ./ejercicio1.sh ;;
        2) ./ejercicio2.sh ;;
        3) ./ejercicio3.sh casa /etc/passwd ;;
        4) exit ;;
        *) echo "Opción no válida"; sleep 1 ;;
    esac
done
