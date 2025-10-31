# Используем базовый образ Ubuntu 22.04
FROM ubuntu:22.04

# Устанавливаем переменные среды для non-interactive режима
ENV DEBIAN_FRONTEND=noninteractive

# Обновляем пакеты и устанавливаем необходимые зависимости
RUN apt-get update && apt-get install -y \
    software-properties-common \
    && add-apt-repository ppa:deadsnakes/ppa \
    && apt-get update && apt-get install -y \
    python3.10 python3.10-venv python3.10-distutils curl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем скрипт в контейнер
COPY test1.py /app/test1.py
COPY req.txt /app/req.txt

# Создаём виртуальное окружение и устанавливаем зависимости (если есть requirements.txt)
RUN python3.10 -m venv venv && \
    ./venv/bin/pip install --upgrade pip setuptools && \
    ./venv/bin/pip install -r /app/req.txt

# Указываем команду запуска
CMD ["./venv/bin/python", "test1.py"]