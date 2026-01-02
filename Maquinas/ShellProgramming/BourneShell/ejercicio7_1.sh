#!/bin/bash
nombre=$1
directorio=$2
ruta="$directorio/$nombre"
if [ -f "$ruta" ]; then
    echo "Es un archivo"
elif [ -d "$ruta" ]; then
    echo "Es un directorio"
else
    echo "Es otra cosa"
fi
