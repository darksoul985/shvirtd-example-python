#!/bin/bash

# Переменные — меняй под свой проект
REPO_URL="git@github.com:darksoul985/shvirtd-example-python.git"
TARGET_DIR="/opt"

echo "--- Начинаем деплой в $TARGET_DIR ---"

# 1. Проверяем, есть ли уже такая папка. Если есть — обновляем, если нет — клонируем.
if [ -d "$TARGET_DIR" ]; then
    echo "Директория существует. Обновляем код..."
    cd "$TARGET_DIR" && sudo git pull
else
    echo "Клонируем репозиторий..."
    sudo git clone "$REPO_URL" "$TARGET_DIR"
    cd "$TARGET_DIR"
fi

# 2. Проверяем наличие .env файла
if [ ! -f ".env" ]; then
    echo "ВНИМАНИЕ: Файл .env не найден в $TARGET_DIR."
    echo "Создайте его, иначе compose не заведется."
fi

# 3. Запуск проекта
echo "Запускаем Docker Compose..."
# Используем sudo, так как работаем в /opt
sudo docker compose up -d --build

echo "--- Деплой завершен! ---"
echo "Статус контейнеров:"
sudo docker compose ps
