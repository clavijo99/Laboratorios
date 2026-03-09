#!/bin/bash

echo "Iniciando laboratorio..."

docker compose up -d --build

sleep 5

echo ""
echo "LABORATORIO LISTO"
echo ""

echo "Máquina víctima: 172.18.0.20"

echo ""
echo "Entrar a Kali:"
echo "docker exec -it kali_attacker bash"

echo ""

trap ctrl_c INT

function ctrl_c() {

echo ""
echo "Eliminando laboratorio..."

docker compose down

echo "Laboratorio eliminado"

exit 0
}

while true; do sleep 1; done
