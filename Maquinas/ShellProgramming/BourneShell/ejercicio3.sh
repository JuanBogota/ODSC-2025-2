#!/bin/bash
clear
palabra=$1
archivo=$2
echo "Buscando '$palabra' en $archivo"
grep "$palabra" "$archivo"
