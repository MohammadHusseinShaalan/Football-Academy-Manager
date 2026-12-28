# Football Academy Manager (OffSiders)

A full-stack football academy management system for administering players, teams, matches, tournaments, match events, and academy statistics. The application provides separate admin and player experiences through a single web interface.

## Features

### Admin

- View academy dashboard and team/player statistics
- Add, edit, and remove players
- Create teams and assign team captains
- Manage team membership requests
- Create and delete tournaments
- Review, accept, reject, or remove tournament registrations
- Create matches and update match scores
- Record goals and assists as match events

### Player

- Create an account and log in
- View personal player information
- Join or leave teams
- View team and tournament information
- Register a team for upcoming tournaments as a team captain
- Change the account password

### General

- Unified admin/player login screen
- Tournament categorization: upcoming, current, and past
- Top scorers, top assisters, and team win/loss/draw statistics
- Customizable interface accent color
- Responsive Express-served frontend

## Tech Stack

- **Frontend:** HTML, CSS, vanilla JavaScript
- **Backend:** Node.js, Express
- **Database:** MariaDB/MySQL
- **Database driver:** MariaDB Node.js Connector

## Project Structure

```text
.
├── server.js                                  # Express server and REST API
├── db/
│   ├── db.js                                  # MariaDB connection pool
│   └── football_academy_complete.sql          # Schema-only database setup
├── front-end/
│   ├── index.html
│   ├── script.js
│   └── styles.css
├── .env.example
└── package.json
```

## Prerequisites

- Node.js 18 or newer
- npm
- MariaDB or MySQL with permission to create tables and views

## Database Setup

The repository includes a schema-only setup file. It creates missing tables and the `team_player_stats` view without inserting sample records or dropping tables.

1. Create a fresh database:

```sql
CREATE DATABASE football_academy;
```

2. Import the schema:

```bash
mysql -u root -p football_academy < db/football_academy_complete.sql
```

Or run [db/football_academy_complete.sql](db/football_academy_complete.sql) in a MariaDB/MySQL client after selecting the `football_academy` database.

The SQL file contains schema only; it does not create demo players, teams, or tournaments. It uses `CREATE TABLE IF NOT EXISTS`, so it is intended for a fresh database and does not migrate an existing schema. Back up any existing database before making schema changes.

## Environment Variables

Copy the example environment file:

```bash
cp .env.example .env
```

On Windows Command Prompt, use:

```bat
copy .env.example .env
```

Then update `.env`:

```dotenv
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_database_password
DB_NAME=football_academy
DB_PORT=3306
PORT=3000
NODE_ENV=development
```

Never commit `.env` or real database credentials.

## Local Installation

```bash
npm install
npm start
```

For automatic server restarts during development:

```bash
npm run dev
```

Open:

```text
http://localhost:3000
```

The frontend is served by Express and uses `http://localhost:3000/api` for API requests when running locally.

## Demo Accounts

An administrator account is built into the backend:

```text
Email: admin@academy.com
Password: 123456
```

Player accounts must exist in the `player` table or be created through the Player Sign Up form.

> ⚠️ The demo admin credentials are for development only. Replace or secure this authentication mechanism before production use.

## Using the Application

1. Start MariaDB/MySQL and ensure the database is accessible.
2. Start the Node.js server.
3. Open `http://localhost:3000`.
4. Log in as an administrator or a player.
5. Use the sidebar to navigate players, teams, matches, tournaments, and statistics.

## API Overview

Base URL:

```text
/api
```

| Area | Methods | Example endpoints |
| --- | --- | --- |
| Authentication | `POST` | `/api/auth/admin/login`, `/api/auth/player/login`, `/api/auth/player/signup` |
| Players | `GET`, `POST`, `PUT`, `DELETE` | `/api/players`, `/api/players/:id` |
| Teams | `GET`, `POST`, `PUT`, `DELETE` | `/api/teams`, `/api/teams/:name` |
| Team requests | `GET`, `POST`, `PUT` | `/api/team-requests`, `/api/team-requests/:id` |
| Tournaments | `GET`, `POST`, `DELETE` | `/api/tournaments`, `/api/tournaments/:id` |
| Tournament requests | `GET`, `POST`, `PUT`, `DELETE` | `/api/tournament-requests`, `/api/tournament-requests/:id` |
| Matches | `GET`, `POST`, `PUT`, `DELETE` | `/api/matches`, `/api/matches/:id` |
| Match events | `GET`, `POST`, `DELETE` | `/api/matches/:id/events`, `/api/matches/:matchId/events/:eventId` |
| Statistics | `GET` | `/api/statistics` |
| Password settings | `PUT` | `/api/settings/password` |

## Database Schema Notes

The project uses direct team names in the `matches` table:

- `host_team_name`
- `guest_team_name`
- `host_team_score`
- `guest_team_score`

Tournament matches and standings also use the `tournament_registration_request` table. Accepted registrations contribute to tournament team lists and calculated points.

## Deployment

The application can be deployed on services that support Node.js and a separate MariaDB/MySQL database. Configure the database and `PORT` values with environment variables.

General deployment settings:

```text
Build command: npm install
Start command: npm start
Required environment: DB_HOST, DB_USER, DB_PASSWORD, DB_NAME, DB_PORT
Optional environment: PORT
```

## Troubleshooting

### Cannot connect to the database

- Confirm MariaDB/MySQL is running.
- Verify `DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, and `DB_PORT`.
- Confirm the database user can access `football_academy`.

### Frontend loads but API calls fail

- Open the browser developer console and check `/api` request responses.
- Ensure the server is running on port `3000` or the configured `PORT`.
- Confirm the required database tables exist.

### `tournament_registration_request` errors

- Confirm the `tournament_registration_request` table exists in the `football_academy` database.
- Confirm referenced `tournament`, `team`, and `player` tables exist.
- Confirm the database schema was created from [db/football_academy_complete.sql](db/football_academy_complete.sql).

## Contributing

1. Fork the repository.
2. Create a feature branch:

```bash
git checkout -b feature/your-feature
```

3. Commit and push your changes.
4. Open a pull request.

## License

This project is listed with the ISC license in `package.json`.
