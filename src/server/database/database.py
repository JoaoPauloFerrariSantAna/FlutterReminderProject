from sqlite3 import connect, Connection
from typing import Any

Query = str

def make_connection() -> Connection:
	return connect("main_database.db")

def create_tables() -> None:
	with make_connection() as db:
		cur = db.cursor()

		cur.execute("""CREATE TABLE IF NOT EXISTS user(
			id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
			name TEXT NOT NULL,
			email TEXT NOT NULL,
			password TEXT NOT NULL)""")

		cur.execute("""CREATE TABLE IF NOT EXISTS reminder(
			id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
			title TEXT NOT NULL,
			description TEXT,
			user_id INTEGER,
			is_completed BOOLEAN DEFAULT FALSE,
			created_at DATETIME DEFAULT CURRENT_TIMESTAMP)""")

		cur.close()

def db_insert(query: Query) -> None:
	with make_connection() as db:
		cur = db.cursor()
		cur.execute(query)
		cur.close()

def db_select(query: Query) -> Any:
	data = None

	with make_connection() as db:
		cur = db.cursor()

		cur.execute(query)

		data = cur.fetchall()

		cur.close()

	return data

if(__name__ == "__main__"):
	create_tables()
