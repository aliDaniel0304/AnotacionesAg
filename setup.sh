#!/bin/bash

# --- Colores ---
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}====================================================${NC}"
echo -e "${BLUE}   Setup Automatizado - AnotacionesAg              ${NC}"
echo -e "${BLUE}====================================================${NC}"

# 1. Configuración de Variables de Entorno (.env)
echo -e "\n${YELLOW}[1/4] Configurando variables de entorno...${NC}"
if [ ! -f .env ]; then
    echo -e "${BLUE}Creando archivo .env desde la plantilla...${NC}"
    cp .env.template .env
    echo -e "${GREEN}Archivo .env creado. ¡RECUERDA EDITARLO CON TUS CREDENCIALES DE SUPABASE!${NC}"
else
    echo -e "${GREEN}El archivo .env ya existe.${NC}"
fi

if [ ! -f frontend/.env ]; then
    echo -e "${BLUE}Creando archivo frontend/.env...${NC}"
    echo "VITE_API_URL=http://localhost:8000" > frontend/.env
    echo "VITE_API_KEY=aguacate123" >> frontend/.env
fi

# 2. Dependencias del Backend
echo -e "\n${YELLOW}[2/4] Instalando dependencias de Python...${NC}"
if ! command -v pip &> /dev/null; then
    echo -e "${RED}Error: pip no está instalado.${NC}"
else
    pip install -r requirements.txt
fi

# 3. Dependencias del Frontend
echo -e "\n${YELLOW}[3/4] Instalando dependencias de React...${NC}"
if ! command -v npm &> /dev/null; then
    echo -e "${RED}Error: npm no está instalado.${NC}"
else
    cd frontend
    # Limpiar instalación previa para evitar corrupción
    rm -rf node_modules package-lock.json
    npm install
    cd ..
fi

# 4. Resumen
echo -e "\n${BLUE}====================================================${NC}"
echo -e "${GREEN}¡Proyecto listo para usar!${NC}"
echo -e "${BLUE}====================================================${NC}"
echo -e "Pasos siguientes:"
echo -e "1. Edita el archivo .env con tu URL y KEY de Supabase."
echo -e "2. Ejecuta './run.sh' para iniciar los servicios."
echo -e "${BLUE}====================================================${NC}"
