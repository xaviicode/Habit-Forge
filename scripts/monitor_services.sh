#!/bin/bash

SERVICIOS=("auth-service" "habit-service" "tracking-service" "analytics-service")
ACTIVOS=0

LOG="/opt/habitforge/logs/monitor.log"

for SERVICIO in "${SERVICIOS[@]}"; do
    if ps aux | grep -q "[n]ode.*$SERVICIO"; then
        echo "[OK] $SERVICIO corriendo"
        ACTIVOS=$((ACTIVOS + 1))
    else
        echo "[ALERTA] $SERVICIO NO esta corriendo"
    fi
done

echo ""
echo "Servicios activos: $ACTIVOS / ${#SERVICIOS[@]}"
echo "$(date '+%Y-%m-%d %H:%M:%S') - Servicios activos: $ACTIVOS / ${#SERVICIOS[@]}" >> $LOG
