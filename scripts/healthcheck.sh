#!/bin/bash

SERVICES="auth-service habit-service tracking-service analytics-service"
ERRORS=0

echo "=== HabitForge Health Check ==="

for SERVICE in $SERVICES; do
  BASE="/opt/habitforge/services/$SERVICE"

  for FILE in "src/server.js" "logs/app.log" "src/.env.example"; do
    if find "$BASE" -type f -name "$(basename $FILE)" -size +0c | grep -q .; then
      echo "[OK]  $SERVICE/$FILE"
    else
      echo "[FAIL] $SERVICE/$FILE — vacio o no existe"
      ERRORS=$((ERRORS + 1))
    fi
  done
done

echo ""
echo "Resultado: $ERRORS problema(s) encontrado(s)"
exit $ERRORS
