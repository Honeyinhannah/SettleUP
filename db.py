import hashlib
import logging
import os
import ssl
import certifi
import pymysql
from dotenv import find_dotenv, load_dotenv

# What the environment held BEFORE reading any .env file (e.g. Render dashboard value)
_BEFORE = os.environ.get("DB_PASSWORD") or ""
_DOTENV_PATH = find_dotenv()
load_dotenv(override=True)


def _fingerprint(password):
    """Safe-to-log summary of a password: length + short hash. Not the password."""
    return f"len={len(password)} sha={hashlib.sha256(password.encode()).hexdigest()[:8]}"


def get_connection():
    """Open a new connection to the SettleUP database."""
    host = os.environ["DB_HOST"]
    kwargs = {
        "host": host,
        "port": int(os.environ.get("DB_PORT", 4000)),
        "user": os.environ["DB_USER"],
        "password": os.environ["DB_PASSWORD"],
        "database": os.environ["DB_NAME"],
        "charset": "utf8mb4",
        "cursorclass": pymysql.cursors.DictCursor,
        "connect_timeout": 10,
    }

    default_ssl = "false" if host in ("127.0.0.1", "localhost") else "true"
    if os.getenv("DB_SSL", default_ssl).lower() in ("1", "true", "yes"):
        kwargs["ssl"] = ssl.create_default_context(cafile=certifi.where())
    else:
        kwargs["ssl_disabled"] = True

    try:
        return pymysql.connect(**kwargs)
    except pymysql.err.OperationalError as e:
        if e.args and e.args[0] == 1045:
            logging.getLogger(__name__).error(
                "DB LOGIN FAILED: user=%r host=%r | used: %s | before .env: %s | .env file found: %r",
                kwargs["user"], host, _fingerprint(kwargs["password"]),
                _fingerprint(_BEFORE), _DOTENV_PATH,
            )
        raise