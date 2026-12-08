#!/bin/bash

DATA=$(date "+%d/%m/%Y")
HORA=$(date "+%H:%M:%S")

echo "================================"
echo "       MONITOR LINUX"
echo "================================"

echo "Data: $DATA"
echo "Hora: $HORA"

echo ""
echo "SERVIDOR:"
hostname

echo ""
echo "USUARIO:"
whoami

echo ""
echo "TEMPO DE ATIVIDADE:"
uptime

echo ""
echo "MEMORIA RAM:"
free -h
USO_RAM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo ""
echo "VERIFICACAO DE MEMORIA RAM:"

if [ "$USO_RAM" -ge 80 ]; then
    echo "ALERTA: uso de memoria RAM elevado! (${USO_RAM}%)"
else
    echo "MEMORIA RAM NORMAL: uso em ${USO_RAM}%"
fi
echo ""
echo "ARMAZENAMENTO:"
df -h /
USO_DISCO=$(df -h / | tail -n 1 | awk '{print $5}' | tr -d '%')

echo ""
echo "VERIFICACAO DE DISCO:"

if [ "$USO_DISCO" -ge 80 ]; then
    echo "ALERTA: uso de disco elevado! (${USO_DISCO}%)"
else
    echo "DISCO NORMAL: uso em ${USO_DISCO}%"
fi
echo ""
echo "================================"
echo "       FIM DO RELATORIO"
echo "================================"

