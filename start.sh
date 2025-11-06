#!/bin/bash
echo "🚀 Запуск Mosquitto..."
mosquitto -c /etc/mosquitto/mosquitto.conf &

sleep 3
echo "⚙️  Запуск bridge.py..."
python3 /app/bridge.py
