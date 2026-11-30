#!/bin/bash

# Ejecuta el script SQL en MySQL directamente
mysql -u root -proot < crear_base_datos.sql

# Verifica si el comando anterior terminó sin errores
if [ $? -eq 0 ]; then
    echo "✅ Base de datos creada con éxito."
else
    echo "❌ Hubo un error al ejecutar el script SQL."
fi

