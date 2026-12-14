# Esports Tournament Management Database
A relational Database built through Maria DB to manage esports gaming tournaments. It stores teams, players, tournaments, team registrations and match results while also demonstrating CRUD operations, joins and aggregations with subqueries through sample queries, [Youtube Video Of Me Explaining](https://youtu.be/Qfy6fzAv1KE)

## Tables
```
Table              |       Purpose
teams              | Esports Team
players            | Players and the team they belong to (NULL = free agent)
tournaments        | Tournaments, their game, city, dates and prize pool
tournament_teams   | Which teams entered which tournament (many to many)
matches            | Every match, its scores and winners
```

## What the SQL Script Covers
- Tables with their primary keys, foreign keys, UNIQUE and NOT NULL constraints
- Indexes on 'matches(match_date)' and 'players(country)'
- INSERT, UPDATE and DELETE
- SELECT with WHERE, LIKE, BETWEEN, ORDER BY and LIMIT
- Aggregations with GROUP BY and HAVING
- INNER, LEFT, RIGHT and FULL JOIN (simulated with UNION)
- Subqueries, a derived table, UNION and EXCEPT

## How to run
1. Open 'esports_tournament.sql' in DBeaver
2. Press Ctrl + A and then ALT + X, if you have run the files individually before and already created tables before this, then an error might show up saying you already have that table created, in this case just click on 'skip all' in the pop up window
3. The script creates the 'esports_event_database', and after its filled with data from insert queries, run whatever query you want

## Files
- 'esports_tournament.sql': the full SQL database script
- 'Esports Tournament Management Database, Databases & Big Data (B103A Databases & Big Data (WS0926)).pdf': the project report with [Youtube Video Of Me Explaining](https://youtu.be/Qfy6fzAv1KE)
- 'er_diagram.png': the ER diagram

## About the data
Teams, players, scores and prize pools come from the League of Legends World Championship 2025 and the IEM Cologne Major 2026. 
Some data is made up on purpose such as the free agent Rookie, a test team that is added and deleted, and the upcoming Winter Showcase 2027. Registration dates and entry fees are sample values.
