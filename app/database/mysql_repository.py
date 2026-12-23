from app.database.connection import get_connection

class MySQLRepository:
    def fetch_all(self, sql, params=None):
        conn = get_connection()
        try:
            cursor = conn.cursor(dictionary=True)
            cursor.execute(sql, params or ())
            return cursor.fetchall()
        finally:
            conn.close()
