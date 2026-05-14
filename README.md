# httpstat-task

Тестовое задание: скрипт для опроса `httpstat.us` + упаковка в Docker +
автоматизация развёртывания через Ansible.

## Структура репозитория

```
.
├── section1/   # Python-скрипт: запросы к httpstat.us и обработка ответов
├── section2/   # Dockerfile (ubuntu:22.04) с этим скриптом
├── section3/   # Ansible playbook: ставим Docker, собираем образ, запускаем
└── README.md   # этот файл
```

В каждой папке есть собственный `README.md` с конкретными командами.

## Что делает скрипт

Делает 5 GET-запросов к `https://httpstat.us` (коды `200, 201, 301, 404, 500`)
и:

- для `1xx/2xx/3xx` логирует статус + тело ответа;
- для `4xx/5xx` бросает исключение (Python) или возвращает ненулевой код
  из функции (bash). В обоих случаях ошибка ловится в основном цикле,
  чтобы остальные запросы успели выполниться.

В `section1` две реализации с одинаковым поведением:

- `check_status.py` Python + `requests`;
- `check_status.sh` bash + `curl`.

В Docker-образе (раздел 2) используется Python-вариант.

## Быстрый прогон

```bash
# Раздел 1 локально, Python
cd section1
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python3 check_status.py

# Раздел 1 локально, bash (нужен только curl)
./check_status.sh

# Раздел 2 Docker
cd ../section2
docker build -t httpstat-checker:latest .
docker run -d --name httpstat-checker httpstat-checker:latest
docker logs httpstat-checker

# Раздел 3 Ansible (на локалхосте)
cd ../section3
sudo apt-get install -y ansible
ansible-playbook playbook.yml --ask-become-pass
```

## Пример вывода

```
13:13:13 [INFO] GET https://httpstat.us/200
13:13:13 [INFO] status=200 body='200 OK'
13:13:13 [INFO] GET https://httpstat.us/201
13:13:13 [INFO] status=201 body='201 Created'
13:13:13 [INFO] GET https://httpstat.us/301
13:13:13 [INFO] status=301 body='301 Moved Permanently'
13:13:13 [INFO] GET https://httpstat.us/404
13:13:13 [ERROR] Bad response from https://httpstat.us/404: status=404 body='404 Not Found'
13:13:13 [INFO] GET https://httpstat.us/500
13:13:13 [ERROR] Bad response from https://httpstat.us/500: status=500 body='500 Internal Server Error'
13:13:13 [INFO] Done. requests=5, failures=2
```
