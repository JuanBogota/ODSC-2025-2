#!/bin/bash
cut -d: -f1,5 /etc/passwd > usuarios_info.txt
echo "Archivo generado: usuarios_info.txt"
