# World Cup – Fullstack Application

## Project Overview

A fullstack web application developed as part of my
Frontend Development education at IT-Högskolan.

The application allows users to explore national football
teams, player squads, group stages, match results and
player statistics. Users can also create their own
starting eleven.

The purpose of this project was to develop a fullstack
application using TypeScript, REST APIs and a relational
database.

## Features

- Browse national teams and player squads
- Explore World Cup groups
- View matches and results
- Explore knockout stages
- View match events and top scorers
- Add new players
- Create a custom starting eleven
- Filter players by position
- Prevent duplicate player selections

## Tech Stack

### Frontend

- Vue 3
- TypeScript
- Vite
- HTML & CSS
- Fetch API

### Backend

- Node.js
- Express
- TypeScript
- SQLite
- Better SQLite3
- tsx

### Development Tools

- Visual Studio Code
- Git
- npm

## Database

The application uses a relational SQLite database
with primary keys, foreign keys and relationships
between teams, players, matches and match events.

The database is initialized using the included
`schema.sql` file.

## Project Structure

```text
world-cup-fullstack/
├── backend/
│   ├── src/
│   │   ├── database.ts
│   │   └── index.ts
│   ├── schema.sql
│   └── package.json
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   │   └── StartEleven.vue
│   │   ├── App.vue
│   │   ├── main.ts
│   │   └── style.css
│   └── package.json
├── .gitignore
└── README.md
```

## Getting Started

### 1. Start the backend

```bash
cd backend
npm install
npm run dev
```

The backend runs at:

http://localhost:3001

### 2. Start the frontend

Open a separate terminal from the project root.

```bash
cd frontend
npm install
npm run dev
```

The frontend is available at:

http://localhost:5173

## Learning Outcomes

Through this project, I gained practical experience in:

- Fullstack development with TypeScript
- Component-based frontend development
- Building and consuming REST APIs
- Relational database design
- SQL queries and database relationships
- Managing application state
- Implementing interactive user interfaces
- Debugging and problem-solving

## Author

**Beyza Eren**

Frontend Development Student at IT-Högskolan, Gothenburg.

## Project Status

Completed educational project.

## Screenshots

### Teams & Squads

![Teams and Squads](screenshots/teams.png)

### Matches & Results

![Matches and Results](screenshots/matches.png)

### Top Goalscorers

![Top Goalscorers](screenshots/top-goalscorers.png)

### Starting Eleven

![Starting Eleven](screenshots/starting-eleven.png)
