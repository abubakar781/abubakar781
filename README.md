# Football Standings 2026-27 (SQL)

A MySQL database of 2026-27 league standings with SQL views and example analysis queries.

## Competitions included

Premier League, La Liga, Bundesliga, Serie A, Saudi Pro League, Süper Lig and the UEFA Champions League (league phase), 150 team rows in total.

## What's inside `football.sql`

- **Tables:** `competitions` and `team_standings`
- **Derived columns:** points per game, goal difference per game, win % and points efficiency %
- **Views:** a cross-league points-per-game ranking, a domestic vs Champions League comparison, and one performance view per competition
- **Data quality checks** and **example analysis queries** at the end of the file

## How to run

> **Warning:** the script starts with `DROP DATABASE IF EXISTS football_2627;`. Rename the database in the script if you already have one with that name.

```bash
mysql -u your_user -p < football.sql
```

Tested on MariaDB 10.11 (MySQL-compatible). It should also work on MySQL 8.

## Data notes

- Each competition has its own "as of" date, from 2026-12-12 to 2026-12-15 (see the `as_of_date` column).
- Premier League `goals_for` / `goals_against` are NULL because that source gave no goal splits.
- Saudi Pro League goal totals do not balance (+3 in total) because some clubs have played 14 games and others 15, so the figures are a mixed snapshot.
- Club names are standardised so the same club matches across competitions (e.g. Bayern Munich, Atlético Madrid).
- Data source: _add your source here_

