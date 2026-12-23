import mysql.connector
from app.config.settings import Settings

def get_connection():
    return mysql.connector.connect(
        host=Settings.MYSQL_HOST, port=Settings.MYSQL_PORT,
        database=Settings.MYSQL_DATABASE, user=Settings.MYSQL_USER,
        password=Settings.MYSQL_PASSWORD
    )
