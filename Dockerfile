FROM python:3.10-slim

WORKDIR /app

RUN apt-get update && apt-get install -y mosquitto curl     && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN chmod +x start.sh

EXPOSE 1883

CMD ["bash", "start.sh"]
