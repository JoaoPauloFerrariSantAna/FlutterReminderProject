# Flutter Reminder Project (FRP)

Project to accomplish activity SISTEMAS MOVEIS 05B-2026/1 from my university:
Unimar.

## Proposal

The proposal is quite simple: just a reminder app that will store all yours TO-DOs.

It can:

- User registration.
- Validate registration.
- Store information in app's backend.
- Login.
- Make reminder.
- Show to user reminder.

## Tools

### Backend

1. Python
	- FastApi (server)
	- mypy (static linter)

### Frontend

1. Dart
	- Flutter

## How to Run

1. Running the backend
	- Run `python3 -m pip install -r requirements.txtx` to install dependencies
	- Run `python3 server/database/database.py` to prepare the DB
	- Run `python3 -m fastapi run` to run the server
2. Running the client
	- Run the `flutter run` command
	- Select option that you may want (i'll go with Chrome):
		`[2]: Chrome (chrome)`