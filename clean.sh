#!/bin/bash

# Script to remove Grafana container and its data volume
# This will completely reset Grafana, removing all dashboards, alerts, and settings

set -e

CONTAINER_NAME="grafana-local"
VOLUME_NAME="silver-observability_grafana_data"

echo "Cleaning up Grafana container and data..."

# Check if container exists and is running
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "Stopping container: ${CONTAINER_NAME}"
    docker stop "${CONTAINER_NAME}" 2>/dev/null || true
    
    echo "Removing container: ${CONTAINER_NAME}"
    docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
    echo "Container removed"
else
    echo "Container ${CONTAINER_NAME} not found (may already be removed)"
fi

# Check if volume exists
if docker volume ls --format '{{.Name}}' | grep -q "^${VOLUME_NAME}$"; then
    echo "Removing volume: ${VOLUME_NAME}"
    docker volume rm "${VOLUME_NAME}" 2>/dev/null || true
    echo "Volume removed"
else
    echo "Volume ${VOLUME_NAME} not found (may already be removed)"
fi


docker compose up -d grafana