FROM ubuntu:22.04

# Без диалогов apt при сборке
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1

# Системные зависимости: python для запуска скрипта, ca-certificates для HTTPS.
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        python3 \
        python3-pip \
        ca-certificates \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Сначала зависимости - так слой с pip-кэшем не пересобирается каждый раз,
# когда меняется только сам скрипт.
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

COPY check_status.py .

CMD ["python3", "check_status.py"]
