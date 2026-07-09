import json
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database import db_select, db_insert

Id = int

server = FastAPI()

server.add_middleware(CORSMiddleware, '*')

def getUserId(name: str, email: str):
	select_query = f"SELECT id FROM user WHERE name = '{name}' and email = '{email}'"
	return db_select(select_query)

@server.post("/api/insertUser")
def insertUser(name: str, password: str, email: str) -> None:
	insert_query = f"""INSERT INTO user(name, email, password)
	VALUES('{name}', '{email}', '{password}')"""

	db_insert(insert_query);

@server.post("/api/insertReminder")
def insertReminder(title: str, descrip: str, uid: Id):
	insert_query = f"""INSERT INTO reminder(title, description, user_id)
	VALUES('{title}', '{descrip}', '{int(uid)}')"""

	db_insert(insert_query)

	return ""

@server.get("/api/getUserId")
def returnId(name: str, email: str) -> Id:
	id = getUserId(name, email)
	return id[0][0]

@server.get("/api/getReminder")
def getReminders(uid: Id):
	select = f"""SELECT reminder.title, reminder.description
	FROM reminder
	JOIN user ON reminder.user_id = user.id
	WHERE user.id = {uid}"""

	db_data = db_select(select)

	# i refuse to use a `zip` here!
	# i've searched in stackoverflow and i got a dict compreheension
	# but i'll not use it in favor of learning
	client_resp = {}

	for i in range(len(db_data)):
		current_data = db_data[i]
		client_resp[f"reminder{i}"] = { "title": current_data[0], "description": current_data[1] }

	return json.dumps(client_resp)
