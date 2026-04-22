#!/bin/bash

# --- Colores ---
BLUE='\033[0;34m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${BLUE}Iniciando AnotacionesAg (Backend + Frontend)...${NC}"

# Función para limpiar procesos al salir
cleanup() {
    echo -e "\n${BLUE}Deteniendo servicios...${NC}"
    kill $BACKEND_PID
    kill $FRONTEND_PID
    exit
}

trap cleanup SIGINT

# Iniciar Backend
echo -e "${GREEN}Lanzando Backend en puerto 8000...${NC}"
python main.py &
BACKEND_PID=$!

# Iniciar Frontend
echo -e "${GREEN}Lanzando Frontend...${NC}"
npm run dev &
FRONTEND_PID=$!

wait
