import os
import ssl
import certifi
import pymysql
from dotenv import load_dotenv

load_dotenv()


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

    return pymysql.connect(**kwargs)