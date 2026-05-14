# Раздел 2 Docker

Dockerfile, который собирает образ на базе `ubuntu:22.04` со скриптом из
первого раздела.

## Сборка

```bash
cd section2
docker build -t httpstat-checker:latest .
```

## Запуск

```bash
docker run --rm --name httpstat-checker httpstat-checker:latest
```

или в detached-режиме, чтобы посмотреть логи отдельно:

```bash
docker run -d --name httpstat-checker httpstat-checker:latest
docker logs -f httpstat-checker
```

## Что внутри образа

- `python3`, `python3-pip`, `ca-certificates`;
- скрипт `check_status.py` из первого раздела;
- python-зависимости из `requirements.txt` (`requests`).

При старте контейнера выполняется `python3 check_status.py`, который
делает 5 запросов к `httpstat.us` и пишет результат в stdout.
Поэтому проверка работоспособности `docker logs <container>`.
