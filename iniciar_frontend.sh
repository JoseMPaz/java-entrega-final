#!/bin/bash

# Asegura ubicarse en la carpeta donde está este script y entra a "front"
cd "$(dirname "$0")/front" || exit

echo "🚀 Levantando frontend en http://localhost:5500"
echo "Presioná Ctrl + C para detener el servidor."

python3 -m http.server 5500

