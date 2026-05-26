#!/bin/bash

echo "Iniciando el despliegue automatico de moto-api"

# Ir a la carpeta del proyecto
cd /home/anzoladavid/moto-api

# Traer cambios desde GitHub
git pull origin master

# Activar entorno virtual
source venv/bin/activate

# Instalar dependencias
pip install -r requirements.txt

# Reiniciar servicio
sudo systemctl restart gigamoto.service

# Verificar estado
sudo systemctl status gigamoto.service

echo "Despliegue completado correctamente"
