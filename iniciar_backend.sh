#!/bin/bash

# Detener el script inmediatamente si ocurre algún error
set -e

# Dar permisos de ejecución al Maven Wrapper por si no los tiene
chmod +x ./mvnw

echo "=== Iniciando la aplicación Spring Boot con Maven Wrapper ==="
./mvnw spring-boot:run

