#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

IMAGE_NAME="nginx-server"
CONTAINER_NAME="nginx-cont"

echo "Сборка образа..."
docker build -t "$IMAGE_NAME" -f nginx/dockerfile ./nginx

echo "Проверка конфигурации Nginx..."
docker run --rm "$IMAGE_NAME" nginx -t

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    echo "Удаление предыдущего контейнера лабораторной..."
    docker rm -f "$CONTAINER_NAME"
fi

echo "Запуск контейнера..."
docker run -d \
    --name "$CONTAINER_NAME" \
    -p 54321:80 \
    --restart unless-stopped \
    "$IMAGE_NAME"

echo "Контейнер запущен. Открой http://localhost:54321"
docker ps --filter "name=$CONTAINER_NAME"
