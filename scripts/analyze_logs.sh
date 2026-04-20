#!/bin/bash
echo "=== Logs recientes de HabitForge ==="
# aquí va el grep del syslog filtrando "habitforge" con tail -10

grep "habitforge" /var/log/syslog | tail -10

echo "=== Total de errores en syslog ==="
# aquí va el grep -i "error" del syslog contando líneas con | wc -l

grep -i "error" /var/log/syslog | wc -l

echo "=== Logs de habitforge-auth (journalctl) ==="
# aquí va el journalctl -u habitforge-auth con las últimas 5 líneas

journalctl -u habitforge-auth -n 5 --no-pager
