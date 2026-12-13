# ESPORTS TOURNAMENT DATABASE

create schema esports_event_database;
use esports_event_database;

# 1. TABLES

create table teams (
    team_id int auto_increment primary key,
    team_name varchar(100) not null unique,
    country varchar(50),
    founded_date date
);

create table players (
    player_id int auto_increment primary key,
    nickname varchar(50) not null unique,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    country varchar(50),
    player_role varchar(30),
    team_id int,					#It is not assigned 'not null' like the others as in our edge cases, we would need it to store null values
    foreign key (team_id) references teams(team_id)
);

create table tournaments (
    tournament_id int auto_increment primary key,
    tournament_name varchar(100) not null,
    game varchar(50) not null,
    city varchar(50),
    start_date date not null,
    end_date date,
    prize_pool decimal(12,2) default 0
);

# Is used to Links teams and tournaments in a many to many relationship
create table tournament_teams (
    registration_id int auto_increment primary key,
    tournament_id int not null,
    team_id int not null,
    registration_date date,
    entry_fee decimal(10,2) default 0,
    final_placement int,
    foreign key (tournament_id) references tournaments(tournament_id),
    foreign key (team_id) references teams(team_id),
    unique (tournament_id, team_id)             # a team registers once per tournament to prevent duplicates
);

create table matches (
    match_id int auto_increment primary key,
    tournament_id int not null,
    round_name varchar(30),
    match_date date not null,
    team1_id int not null,
    team2_id int not null,
    team1_score int default 0,
    team2_score int default 0,
    winner_team_id int,
    match_status varchar(20) default 'Scheduled',
    foreign key (tournament_id) references tournaments(tournament_id),
    foreign key (team1_id) references teams(team_id),
    foreign key (team2_id) references teams(team_id),
    foreign key (winner_team_id) references teams(team_id)
);

# 2. INDEXES to help speed up search on these columns

create index idx_matches_date on matches(match_date);
create index idx_players_country on players(country);

# 3. INSERT DATA

#The founded_date is assumed the 1st of January of the founding year as only the year is known publically and not the exact dates
insert into teams (team_name, country, founded_date) values
('Team Falcons', 'Saudi Arabia', '2017-01-01'),
('FURIA', 'Brazil', '2017-01-01'),
('Team Spirit', 'Russia', '2015-01-01'),
('Aurora Gaming', 'Turkey', null),
('T1', 'South Korea', '2004-01-01'),
('KT Rolster', 'South Korea', '1999-01-01'),
('Gen.G', 'South Korea', '2017-01-01'),
('Top Esports', 'China', '2017-01-01');

# A few well-known players per team (Aurora Gaming and Top Esports have none on purpose as they are edge cases)
insert into players (nickname, first_name, last_name, country, player_role, team_id) values
('karrigan', 'Finn', 'Andersen', 'Denmark', 'IGL', 1),
('m0NESY', 'Ilya', 'Osipov', 'Russia', 'AWPer', 1),
('NiKo', 'Nikola', 'Kovac', 'Bosnia and Herzegovina', 'Rifler', 1),
('FalleN', 'Gabriel', 'Toledo', 'Brazil', 'IGL', 2),
('KSCERATO', 'Kaike', 'Cerato', 'Brazil', 'Rifler', 2),
('donk', 'Danil', 'Kryshkovets', 'Russia', 'Rifler', 3),
('sh1ro', 'Dmitriy', 'Sokolov', 'Russia', 'AWPer', 3),
('Faker', 'Sang-hyeok', 'Lee', 'South Korea', 'Mid', 5),
('Keria', 'Min-seok', 'Ryu', 'South Korea', 'Support', 5),
('Gumayusi', 'Min-hyeong', 'Lee', 'South Korea', 'ADC', 5),
('Bdd', 'Bo-seong', 'Gwak', 'South Korea', 'Mid', 6),
('Cuzz', 'Woo-chan', 'Moon', 'South Korea', 'Jungle', 6),
('Chovy', 'Ji-hoon', 'Jeong', 'South Korea', 'Mid', 7),
('Canyon', 'Geon-bu', 'Kim', 'South Korea', 'Jungle', 7),
('Ruler', 'Jae-hyuk', 'Park', 'South Korea', 'ADC', 7),
('Rookie', 'Tim', 'Vogel', 'Austria', 'Entry', null);   # A made up free agent as an edge case

# The Tournament 3 is made up, so we have an upcoming event
insert into tournaments (tournament_name, game, city, start_date, end_date, prize_pool) values
('League of Legends World Championship 2025', 'League of Legends', 'Chengdu', '2025-10-14', '2025-11-09', 5000000),
('IEM Cologne Major 2026', 'Counter-Strike 2', 'Cologne', '2026-06-02', '2026-06-21', 1250000),
('Winter Showcase 2027', 'League of Legends', 'Seoul', '2027-01-15', '2027-01-17', 50000);

# These Placements are real (3 = tied 3rd-4th). Registration dates and entry fees are just sample values
insert into tournament_teams (tournament_id, team_id, registration_date, entry_fee, final_placement) values
(1, 5, '2025-09-01', 500, 1),
(1, 6, '2025-09-01', 500, 2),
(1, 7, '2025-09-02', 500, 3),
(1, 8, '2025-09-02', 500, 3),
(2, 1, '2026-05-01', 500, 1),
(2, 2, '2026-05-01', 500, 2),
(2, 3, '2026-05-02', 500, 3),
(2, 4, '2026-05-02', 500, 3),
(3, 5, '2026-12-01', 300, null),
(3, 7, '2026-12-02', 300, null);

# Real results from the League Of Legends Worlds Championship 2025 (matches 1-3) and IEM Cologne Major 2026 (matches 4-6)
insert into matches (tournament_id, round_name, match_date, team1_id, team2_id, team1_score, team2_score, winner_team_id) values
(1, 'Semi-final', '2025-11-01', 6, 7, 3, 1, 6),
(1, 'Semi-final', '2025-11-02', 5, 8, 3, 0, 5),
(1, 'Final', '2025-11-09', 5, 6, 3, 2, 5),
(2, 'Semi-final', '2026-06-20', 2, 4, 2, 0, 2),
(2, 'Semi-final', '2026-06-20', 3, 1, 1, 2, 1),
(2, 'Final', '2026-06-21', 1, 2, 3, 0, 1);

# Upcoming match (no score or winner yet)
insert into matches (tournament_id, round_name, match_date, team1_id, team2_id) values
(3, 'Semi-final', '2027-01-15', 5, 7);

# 4. UPDATE and DELETE

update matches set match_status = 'Finished' where winner_team_id is not null;

update tournaments set prize_pool = 75000 where tournament_id = 3;

insert into teams (team_name, country) values ('Test Team', 'Nowhere');

delete from teams where team_name = 'Test Team';

# 5. QUERIES

# Filtering and sorting
select * from players where country = 'South Korea';
select * from players where nickname like 'R%';
select * from players where team_id is null;
select * from tournaments where prize_pool between 1000000 and 5000000;
select * from tournaments order by prize_pool desc limit 2;
select * from tournaments where year(start_date) = 2025;

# Aggregations
select count(*), max(prize_pool) as biggest, min(prize_pool) as smallest, avg(prize_pool) as average
from tournaments;

# CASE to label prize size
select tournament_name, prize_pool,
case when prize_pool < 100000 then 'LOW'
     when prize_pool < 2000000 then 'MEDIUM'
     else 'HIGH' end as prize_level
from tournaments;

# GROUP BY and HAVING
select country, count(*) as total_players from players group by country;

select game, avg(prize_pool) as avg_prize from tournaments
group by game having avg(prize_pool) > 2000000;

# INNER JOIN: players with their team
select p.nickname, p.player_role, t.team_name
from players p join teams t on t.team_id = p.team_id;

# LEFT JOIN: players without a team
select p.nickname
from players p left join teams t on t.team_id = p.team_id
where t.team_id is null;

# LEFT JOIN: teams that have no players
select t.team_name
from teams t left join players p on p.team_id = t.team_id
where p.player_id is null;

# RIGHT JOIN: all teams, even without players
select t.team_name, p.nickname
from players p right join teams t on t.team_id = p.team_id;

# FULL JOIN (LEFT + RIGHT with UNION)
select p.nickname, t.team_name
from players p left join teams t on t.team_id = p.team_id
union
select p.nickname, t.team_name
from players p right join teams t on t.team_id = p.team_id;

# The Champion of each tournament
select tr.tournament_name, t.team_name as champion
from tournament_teams tt
join tournaments tr on tr.tournament_id = tt.tournament_id
join teams t on t.team_id = tt.team_id
where tt.final_placement = 1;

# Full match results
select m.match_id, tr.tournament_name, m.round_name, t1.team_name as team_1, t2.team_name as team_2,
m.team1_score, m.team2_score, w.team_name as winner, m.match_status
from matches m
join tournaments tr on tr.tournament_id = m.tournament_id
join teams t1 on t1.team_id = m.team1_id
join teams t2 on t2.team_id = m.team2_id
left join teams w on w.team_id = m.winner_team_id;

# Entry fees per tournament
select tr.tournament_name, count(*) as teams, sum(tt.entry_fee) as total_fees
from tournaments tr join tournament_teams tt on tr.tournament_id = tt.tournament_id
group by tr.tournament_id, tr.tournament_name having count(*) >= 2;

# Wins per team
select t.team_name, count(*) as wins
from matches m join teams t on t.team_id = m.winner_team_id
group by t.team_id, t.team_name order by wins desc;

# Subquery: prize above the average
select *, (select avg(prize_pool) from tournaments) as avg_of_all_prizes
from tournaments
where prize_pool > (select avg(prize_pool) from tournaments);

# Derived table
select * from (select * from players where country = 'South Korea') p
join teams t on t.team_id = p.team_id;

# UNION and EXCEPT
select country from teams union select country from players;
select country from players except select country from teams;
# 6 - TRANSACTIONS, Experimental Transaction part
start transaction;
update tournaments set prize_pool = prize_pool + 5000 where tournament_id = 3;
select tournament_name, prize_pool from tournaments where tournament_id = 3;   # it shows 80000
rollback;
select tournament_name, prize_pool from tournaments where tournament_id = 3;   # goes back to 75000