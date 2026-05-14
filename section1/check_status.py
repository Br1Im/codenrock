import logging
import requests

URL = "https://httpstat.us"
CODES = [200, 201, 301, 404, 500]

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s",
    datefmt="%H:%M:%S",
)


def check(code):
    r = requests.get(f"{URL}/{code}", timeout=10, allow_redirects=False)
    if r.status_code >= 400:
        raise Exception(f"bad status {r.status_code} for {r.url}, body={r.text!r}")
    logging.info(f"{r.status_code} {r.url} -> {r.text.strip()!r}")


def main():
    fails = 0
    for c in CODES:
        try:
            check(c)
        except Exception as e:
            logging.error(e)
            fails += 1
    logging.info(f"done, {len(CODES)} requests, {fails} failed")


if __name__ == "__main__":
    main()
