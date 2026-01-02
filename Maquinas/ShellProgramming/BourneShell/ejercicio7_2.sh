#!/bin/bash
echo "Intentos fallidos al usuario root:"
grep "Failed password for root" /var/log/auth.log | tee intentos.txt
echo "Total de intentos:"
grep "Failed password for root" /var/log/auth.log | wc -l
