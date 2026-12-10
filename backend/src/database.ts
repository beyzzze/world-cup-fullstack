import Database = require('better-sqlite3');
import path from 'path';
import fs from 'fs';

const dbPath = path.join(__dirname, '../worldcup.db');
const dbExists = fs.existsSync(dbPath);

const db = new Database(dbPath);

// Skapar databasen från schema.sql
if (!dbExists) {
  const schemaPath = path.join(__dirname, '../schema.sql');

  if (fs.existsSync(schemaPath)) {
    const schema = fs.readFileSync(schemaPath, 'utf8');
    db.exec(schema);

    console.log(
      'Databasen har påbörjats med lag, spelare och matcher från schema.sql!'
    );
  } else {
    console.error('Hittar ej schema.sql!');
  }
}

export default db;
