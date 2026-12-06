import os
import ssl
import pymysql
from dotenv import load_dotenv

load_dotenv()


def get_connection():
    """Open a new connection to the SettleUP database."""
    kwargs = {
        "host": os.environ["DB_HOST"],
        "port": int(os.environ.get("DB_PORT", 4000)),
        "user": os.environ["DB_USER"],
        "password": os.environ["DB_PASSWORD"],
        "database": os.environ["DB_NAME"],
        "charset": "utf8mb4",
        "cursorclass": pymysql.cursors.DictCursor,
    }
    if os.getenv("DB_SSL", "true").lower() not in ("0", "false", "no"):
        kwargs["ssl"] = ssl.create_default_context()

    return pymysql.connect(**kwargs)