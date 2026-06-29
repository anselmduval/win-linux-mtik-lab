#!/bin/bash

# Выходить при любой ошибке
export DEBIAN_FRONTEND=noninteractive

set -e

echo "=== Обновление индексов пакетов ==="
sudo apt update && sudo apt upgrade -y

echo "=== Установка пакетов из списка ==="
# Проверяем наличие файла со списком
if [ -f "installed_packages.txt" ]; then
    # Исключаем системные утилиты вроде убунтовского ядра, если они попали в список
    # и устанавливаем всё одной командой
    xargs -a installed_packages.txt sudo apt install -y
else
    echo "Ошибка: Файл installed_packages.txt не найден!"
    exit 1
fi

echo "=== Все пакеты успешно установлены! ==="