-- Finding an specific player
SELECT
    id,
    first_name,
    last_name,
    home_country
FROM players
WHERE first_name = 'Hector'
   AND last_name = 'Lopez';

-- Finding record of one player
SELECT
    p.id AS player_id,
    p.first_name,
    p.last_name,
    p.home_country,
    s.season,
    sc.name AS school,
    c.name AS conference,
    pos.name AS position,
    ps.class_year,
    ps.jersey
FROM players p
JOIN player_seasons ps ON ps.player_id = p.id
JOIN seasons s ON s.id = ps.season_id
JOIN schools sc ON sc.id = ps.school_id
JOIN conferences c ON c.id = sc.conference_id
JOIN positions pos ON pos.id = ps.position_id
WHERE p.id = 1
ORDER BY s.season;

-- Get a player's current school (most recent)
SELECT
    p.id AS player_id,
    p.first_name,
    p.last_name,
    sc.name AS current_school,
    ps.class_year,
    ps.jersey,
    s.season
FROM players p
JOIN player_seasons ps ON ps.player_id = p.id
JOIN seasons s ON s.id = ps.season_id
JOIN schools sc ON sc.id = ps.school_id
WHERE p.id = 1
ORDER BY s.id DESC
LIMIT 1;

-- Use career totals view
SELECT *
FROM player_career_totals
WHERE player_id = 1;

-- Totals season of a player
SELECT
    p.id AS player_id,
    p.first_name,
    p.last_name,
    s.season,
    sc.name AS school,
    COUNT(DISTINCT pgs.game_id) AS games_played,
    SUM(pgs.minutes) AS season_minutes,
    SUM(pgs.goals) AS season_goals,
    SUM(pgs.assists) AS season_assists,
    SUM(pgs.shots) AS season_shots,
    SUM(pgs.yellow_cards) AS season_yellow_cards,
    SUM(pgs.red_cards) AS season_red_cards
FROM players p
JOIN player_seasons ps ON ps.player_id = p.id
JOIN seasons s ON s.id = ps.season_id
JOIN schools sc ON sc.id = ps.school_id
LEFT JOIN player_game_stats pgs ON pgs.player_season_id = ps.id
WHERE p.id = 1
GROUP BY p.id, p.first_name, p.last_name, s.id, s.season, sc.name
ORDER BY s.season;

-- Top career scorers, conference-wide.
SELECT
    player_id,
    first_name,
    last_name,
    career_goals
FROM player_career_totals
ORDER BY career_goals DESC
LIMIT 10;

-- Top scorers for one specific season
SELECT
    p.id AS player_id,
    p.first_name,
    p.last_name,
    sc.name AS school,
    s.season,
    SUM(pgs.goals) AS season_goals
FROM player_game_stats pgs
JOIN player_seasons ps ON ps.id = pgs.player_season_id
JOIN players p ON p.id = ps.player_id
JOIN schools sc ON sc.id = ps.school_id
JOIN seasons s ON s.id = ps.season_id
WHERE ps.season_id = 5
GROUP BY p.id, p.first_name, p.last_name, sc.name, s.season
ORDER BY season_goals DESC
LIMIT 10;

-- Top assist providers, career-wide.
SELECT
    player_id,
    first_name,
    last_name,
    career_assists
FROM player_career_totals
ORDER BY career_assists DESC
LIMIT 10;

-- Leaderboard of a school
SELECT
    p.id AS player_id,
    p.first_name,
    p.last_name,
    SUM(pgs.goals) AS career_goals_at_school,
    SUM(pgs.assists) AS career_assists_at_school
FROM player_game_stats pgs
JOIN player_seasons ps ON ps.id = pgs.player_season_id
JOIN players p ON p.id = ps.player_id
WHERE ps.school_id = 12
GROUP BY p.id, p.first_name, p.last_name
ORDER BY career_goals_at_school DESC
LIMIT 10;

-- Head to head comparisson
SELECT *
FROM player_career_totals
WHERE player_id IN (1, 2);

-- Schedule and results for one school in one season
SELECT *
FROM game_results
WHERE (home_school = 'York University' OR away_school = 'York University')
  AND season = '2025-26'
ORDER BY game_date;

-- Full transfer timeline for one player
SELECT
    s.season,
    sc.name AS school,
    ps.class_year
FROM player_seasons ps
JOIN seasons s ON s.id = ps.season_id
JOIN schools sc ON sc.id = ps.school_id
WHERE ps.player_id = 1
ORDER BY s.id;
