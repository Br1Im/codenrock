#!/usr/bin/env bash
# То же, что check_status.py, только на bash + curl.
#
# Логика:
#   1xx/2xx/3xx - пишем в лог статус и тело;
#   4xx/5xx     - возвращаем ненулевой код из fetch() (для bash это
#                 наш аналог "исключения"), ловим его в основном цикле
#                 и логируем как ошибку - чтобы прогон не прерывался
#                 на середине списка.
#
# Запуск:
#   ./check_status.sh

set -u

BASE_URL="${HTTPSTAT_URL:-https://httpstat.us}"
TIMEOUT="${HTTPSTAT_TIMEOUT:-10}"

# Уберём возможный завершающий слэш в BASE_URL.
BASE_URL="${BASE_URL%/}"

CODES=(200 201 301 404 500)


log() {
    # log LEVEL message...
    local level="$1"; shift
    printf '%s [%s] %s\n' "$(date '+%H:%M:%S')" "$level" "$*" >&2
}


fetch() {
    local code="$1"
    local url="$BASE_URL/$code"
    log INFO "GET $url"

    local body_file
    body_file=$(mktemp)
    local http=""

    # --max-time чтобы не висеть, -o пишем тело в файл,
    # --write-out печатает реальный http-код.
    if ! http=$(curl -sS \
                     --max-time "$TIMEOUT" \
                     -H 'Accept: text/plain' \
                     -o "$body_file" \
                     --write-out '%{http_code}' \
                     "$url"); then
        rm -f "$body_file"
        log ERROR "Network error for code=$code"
        return 2
    fi

    local body
    body=$(<"$body_file")
    rm -f "$body_file"
    [[ -z "$body" ]] && body="<empty body>"

    if (( http >= 100 && http < 400 )); then
        log INFO "status=$http body='$body'"
        return 0
    fi

    log ERROR "Bad response from $url: status=$http body='$body'"
    return 1
}


main() {
    local fail=0
    local code
    for code in "${CODES[@]}"; do
        if ! fetch "$code"; then
            fail=$((fail + 1))
        fi
    done
    log INFO "Done. requests=${#CODES[@]}, failures=$fail"
}

main "$@"
