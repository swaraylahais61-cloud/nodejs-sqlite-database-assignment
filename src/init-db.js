const fs = require('node:fs');
const path = require('node:path');
const db = require('./database');

try {
  const databaseDirectory = path.join(__dirname, '..', 'database');
  const schema = fs.readFileSync(path.join(databaseDirectory, 'schema.sql'), 'utf8');
  const data = fs.readFileSync(path.join(databaseDirectory, 'data.sql'), 'utf8');

  db.exec(schema);
  db.exec(data);

  const violations = db.pragma('foreign_key_check');
  if (violations.length > 0) {
    throw new Error(`Foreign key violations found: ${JSON.stringify(violations)}`);
  }

  const tables = db
    .prepare(`
      SELECT name
      FROM sqlite_master
      WHERE type = 'table' AND name != 'sqlite_sequence'
      ORDER BY name
    `)
    .all();
  const enrollments = db
    .prepare(`
      SELECT s.full_name, s.email, c.course_code, e.grade
      FROM enrollments AS e
      JOIN students AS s ON s.student_id = e.student_id
      JOIN courses AS c ON c.course_id = e.course_id
      ORDER BY s.student_id, c.course_id
    `)
    .all();

  console.log('Database initialized.');
  console.log('Tables:', tables.map((table) => table.name).join(', '));
  console.log('Current enrollments:');
  console.table(enrollments);
} finally {
  db.close();
}
