# Course Registration Database

A small course-registration database project that demonstrates relational database design and common SQL operations. Node.js runs the SQL scripts against a local SQLite database.

## Project objectives

- Model students, courses, and their enrollments.
- Demonstrate table creation and modification with SQL DDL.
- Demonstrate inserting, querying, updating, and deleting records with SQL DML.
- Enforce relationships between tables with primary and foreign keys.

## Technologies

- **Node.js** with CommonJS modules
- **SQLite** for a local `database.db` file; no separate database server is needed
- **better-sqlite3** as the Node.js SQLite driver

## Database structure

- **Students** stores a student's name, unique email address, and enrollment date.
- **Courses** stores a unique course code, title, and credit count.
- **Enrollments** connects students to courses. A composite primary key prevents duplicate registrations; foreign keys require each student and course to exist. Grades may be empty until assigned and otherwise must be between 0 and 100. Course credits must be between 1 and 6.

## DDL and DML examples

The DDL examples are in `database/schema.sql`. It creates the three application tables, then creates a temporary `ddl_demo` table, adds a `notes` column with `ALTER TABLE`, and drops only that temporary table. The application tables are not dropped.

The DML examples are in `database/data.sql`. They insert three students, three courses, and four initial enrollments; select joined enrollment records; update Simone Swaray's email and grade; delete Mohammed Ali's sample enrollment; and select the remaining enrollments. Sample inserts use `INSERT OR IGNORE`, so repeated runs do not duplicate records with the same IDs. Foreign-key enforcement is enabled by the Node.js database connection.

## Project structure

```text
database_project/
├── database/
│   ├── database.db
│   ├── schema.sql
│   └── data.sql
├── src/
│   ├── database.js
│   └── init-db.js
├── README.md
├── Screenshot 2026-12-14 185509.png
├── package.json
├── package-lock.json
└── .gitignore
```

`src/database.js` opens the database and enables foreign keys. `src/init-db.js` executes the SQL files, checks referential integrity, and prints the final enrollment query.

## Install and run

Install [Node.js](https://nodejs.org/), open a terminal in the project directory, and install the dependency:

```powershell
npm install
```

Initialize the database and print the results:

```powershell
npm start
```

You can also run `npm run db:init`; it performs the same initialization. Both commands use `database/database.db` by default. If you change sample IDs or seed records and want a clean rebuild, remove the generated database before initializing again:

```powershell
Remove-Item database\database.db
npm start
```

## Expected results and execution evidence

On a fresh database, initialization creates the three application tables and finishes with three enrollments:

| Student | Email | Course | Grade |
|---|---|---|---:|
| Isaac Faiyah | isaac.faiyah@example.edu | CS101 | 94 |
| Isaac Faiyah | isaac.faiyah@example.edu | DB201 | 88 |
| Simone Swaray | simone.ortiz2@example.edu | DB201 | 91 |

Mohammed Ali's enrollment is deleted, but his student record remains. The runner reports an error if it finds a foreign-key violation.

![alt text](<Screenshot 2026-12-14 185509.png>)

*Figure 1. Terminal evidence of `npm start` executing and printing enrollment results. The capture includes output from an earlier run above the later initialization output.*
