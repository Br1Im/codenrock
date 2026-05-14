# Раздел 1

Два варианта одной задачи на Python и на bash. Делают 5 GET-запросов
к `httpstat.us` (коды 200, 201, 301, 404, 500):

- 1xx/2xx/3xx логируется статус и тело;
- 4xx/5xx бросается исключение / возвращается ненулевой код, который
  ловится в основном цикле, чтобы прогон не падал на середине.

## Python

```bash
cd section1
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python3 check_status.py
```

## Bash

```bash
cd section1
./check_status.sh
```

В bash-варианте можно поменять адрес сервиса через переменную
`HTTPSTAT_URL` полезно, если httpstat.us в момент проверки лежит.
