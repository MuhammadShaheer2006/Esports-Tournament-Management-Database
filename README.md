# Esports Tournament Management Database
A relational Database built through Maria DB to manage esports gaming tournaments. It stores teams, players, tournaments, team registrations and match results while also demonstrating CRUD operations, joins and aggregations with subqueries through sample queries
## Tables
```
Table              |       Purpose
teams              | Esports Team
players            | Players and the team they belong to (NULL = free agent)
tournaments        | Tournaments, their game, city, dates and prize pool
tournament_teams   | Which teams entered which tournament (many to many)
matches            | Every match, its scores and winners
```
