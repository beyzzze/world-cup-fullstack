import express, { Request, Response } from 'express';
import cors from 'cors';
import db from './database';

const app = express();
const PORT = 3001;

app.use(cors());
app.use(express.json());

// alla lag
app.get('/api/teams', (req: Request, res: Response) => {
  try {
    const teams = db.prepare(`
      SELECT
        teams.id,
        teams.name,
        teams.flag_url,
        groups.name AS group_name
      FROM teams
      INNER JOIN groups
        ON teams.group_id = groups.id
    `).all();

    res.json(teams);

  } catch (error) {
    console.error('Databasfel vid lag:', error);

    res.status(500).json({
      error: 'Kunde inte hämta lag'
    });
  }
});


// hämtar spelare via lag-id
app.get('/api/teams/:id/players', (req: Request, res: Response) => {
  try {
    const players = db.prepare(`
      SELECT *
      FROM players
      WHERE team_id = ?
    `).all(req.params.id);

    res.json(players);

  } catch (error) {
    console.error('Databasfel vid spelare:', error);

    res.status(500).json({
      error: 'Kunde inte hämta spelare'
    });
  }
});

// lägga till spelare
app.post('/api/players', (req: Request, res: Response) => {
  try {
    const {
      name,
      position,
      age,
      club,
      image_url,
      team_id
    } = req.body;

    if (!name || !position || !age || !club || !team_id) {
      return res.status(400).json({
        error: 'Alla obligatoriska fält måste fyllas i'
      });
    }

    const result = db.prepare(`
      INSERT INTO players
      (
        name,
        position,
        age,
        club,
        image_url,
        team_id
      )
      VALUES (?, ?, ?, ?, ?, ?)
    `).run(
      name,
      position,
      age,
      club,
      image_url || null,
      team_id
    );

    const newPlayer = db.prepare(`
      SELECT *
      FROM players
      WHERE id = ?
    `).get(result.lastInsertRowid);

    res.status(201).json(newPlayer);

  } catch (error) {
    console.error('Fel på databasen när spelare lades till:', error);

    res.status(500).json({
      error: 'Kunde inte lägga till spelare'
    });
  }
});


// matcher
app.get('/api/matches', (req: Request, res: Response) => {
  try {
    const matches = db.prepare(`
      SELECT
        m.id,
        m.stage,
        m.match_date,
        m.home_score,
        m.away_score,
        m.home_penalties,
        m.away_penalties,
        m.status,
        t1.name AS home_team,
        t1.flag_url AS home_flag,
        t2.name AS away_team,
        t2.flag_url AS away_flag
      FROM matches m
      INNER JOIN teams t1
        ON m.home_team_id = t1.id
      INNER JOIN teams t2
        ON m.away_team_id = t2.id
    `).all();

    res.json(matches);

  } catch (error) {
    console.error('Databasfel vid matcher:', error);

    res.status(500).json({
      error: 'Kunde inte hämta matcher'
    });
  }
});


// matchhändelser mål, kort
app.get('/api/matches/:id/events', (req: Request, res: Response) => {
  try {
    const matchId = Number(req.params.id);

    const events = db.prepare(`
      SELECT
        me.id,
        me.match_id,
        me.event_type,
        me.minute,
        p.name AS player_name,
        t.name AS team_name
      FROM match_events me
      INNER JOIN players p
        ON me.player_id = p.id
      INNER JOIN teams t
        ON p.team_id = t.id
      WHERE me.match_id = ?
      ORDER BY me.minute ASC
    `).all(matchId);

    res.json(events);

  } catch (error) {
    console.error('Databasfel vid matchhändelser:', error);

    res.status(500).json({
      error: 'Kunde inte hämta matchhändelser'
    });
  }
});

// Toppskyttar
app.get('/api/top-scorers', (req: Request, res: Response) => {
  try {
    const scorers = db.prepare(`
      SELECT
        ts.id,
        ts.ranking,
        ts.player_name,
        ts.goals,
        t.name AS team_name,
        t.flag_url AS team_flag
      FROM top_scorers ts
      INNER JOIN teams t
        ON ts.team_id = t.id
      ORDER BY ts.ranking ASC
    `).all();

    res.json(scorers);

  } catch (error) {
    console.error('Databasfel vid toppskyttar:', error);

    res.status(500).json({
      error: 'Kunde inte hämta toppskyttar'
    });
  }
});

app.get('/api/players', (req: Request, res: Response) => {
  try {
    const players = db.prepare(`
      SELECT
        players.id,
        players.name,
        players.position,
        players.age,
        players.club,
        players.image_url,
        players.team_id,
        teams.name AS team_name
      FROM players
      INNER JOIN teams
        ON players.team_id = teams.id
      ORDER BY players.name ASC
    `).all()

    res.json(players)

  } catch (error) {
    console.error('Databasfel vid spelare:', error)

    res.status(500).json({
      error: 'Kunde inte hämta spelare'
    })
  }
})

app.listen(PORT, () => {
  console.log(`Servern körs på http://localhost:${PORT}`);
});
