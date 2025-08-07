#!/usr/bin/env bash

# ============================================
# Skript: down.sh
# Beschreibung: Stoppt Docker-Dienste und entfernt optional Volumes.
# Verwendung:
#   ./down.sh        - Stoppt nur die Dienste
#   ./down.sh -v     - Stoppt die Dienste und entfernt Daten-Volumes
# ============================================

# Funktion zum Entfernen von Docker-Volumes
remove_volumes() {
  echo "Docker-Volumes werden entfernt..."
  sleep 2
  docker volume rm mysql_data
}

# Docker-Dienste stoppen
echo "Docker-Dienste werden gestoppt..."
docker-compose down

# Überprüfen, ob das Volume-Entfernung-Flag gesetzt ist
if [[ "$1" == "-v" ]]; then
  remove_volumes
fi