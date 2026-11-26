-- Auxiliary SQL reference for relational checks; primary OLAP queries: src/mdx/Q01.mdx to Q15.mdx
-- Read-only; existing NBA_DW schema and SSIS unchanged.
USE NBA_DW;
GO

-- Q01
SELECT TOP 5
    t.full_name,
    COUNT(*) AS total_games,
    SUM(f.is_win) AS total_wins,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS win_rate_pct
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_season s ON f.season_id = s.season_id
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE t.conference = 'Western Conference'
  AND s.season_type = 'Regular Season'
  AND d.year_number = 2022
GROUP BY t.full_name
ORDER BY win_rate_pct DESC;
GO

-- Q02
SELECT
    t.division,
    d.month_name,
    ROUND(AVG(f.pts), 2) AS avg_points,
    ROUND(AVG(CAST(f.plus_minus AS DECIMAL(18,4))), 2) AS avg_plus_minus
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE t.division IN ('Pacific', 'Atlantic', 'Southeast')
  AND d.year_number = 2023
  AND d.month_number IN (1, 2, 3)
GROUP BY t.division, d.month_name, d.month_number
ORDER BY t.division, d.month_number;
GO

-- Q03
SELECT
    t.conference,
    CASE WHEN f.is_home = 1 THEN 'Home' ELSE 'Away' END AS court_location,
    COUNT(*) AS total_games,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS win_rate_pct
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_season s ON f.season_id = s.season_id
WHERE s.season_id % 10000 = 2022
GROUP BY t.conference, f.is_home
ORDER BY t.conference, f.is_home DESC;
GO

-- Q04
SELECT TOP 10
    t.full_name,
    COUNT(*) AS playoff_games,
    ROUND(AVG(f.ast), 2) AS avg_assists,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS win_rate_pct
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_season s ON f.season_id = s.season_id
WHERE s.season_type = 'Playoffs'
GROUP BY t.full_name
ORDER BY avg_assists DESC;
GO

-- Q05
WITH SeasonEra AS (
    SELECT season_id,
        CASE WHEN season_id % 10000 >= 2014 THEN '3-Point Revolution Era'
             WHEN season_id % 10000 >= 1999 THEN 'Pace Space Era'
             WHEN season_id % 10000 >= 1980 THEN 'Jordan Era'
             ELSE 'Early Pioneer Era' END AS era_label
    FROM dbo.dim_season
)
SELECT
    s.era_label,
    COUNT(DISTINCT f.game_id) AS total_games,
    ROUND(AVG(f.fg3m), 2) AS avg_fg3_made_per_team,
    ROUND(AVG(f.fg3a), 2) AS avg_fg3_attempted_per_team,
    CAST(SUM(f.fg3m) * 100.0 / NULLIF(SUM(f.fg3a), 0) AS DECIMAL(5,2)) AS fg3_accuracy_pct,
    CAST(SUM(f.fg3a) * 100.0 / NULLIF(SUM(f.fga), 0) AS DECIMAL(5,2)) AS fg3_attempt_share_pct
FROM dbo.fact_team_game f
JOIN SeasonEra s ON f.season_id = s.season_id
GROUP BY s.era_label
ORDER BY avg_fg3_made_per_team DESC;
GO

-- Q06
SELECT
    t.full_name,
    COUNT(*) AS total_games,
    ROUND(AVG(f.pts_paint), 2) AS avg_paint_points,
    ROUND(AVG(f.pts), 2) AS avg_total_points
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE t.full_name IN (
    'Los Angeles Lakers', 'Golden State Warriors',
    'Boston Celtics', 'Miami Heat', 'Denver Nuggets'
)
  AND d.year_number = 2023
GROUP BY t.full_name
ORDER BY avg_paint_points DESC;
GO

-- Q07
WITH RankedTeams AS (
    SELECT
        t.division,
        t.full_name,
        SUM(f.is_win) AS total_wins,
        CAST(SUM(f.fgm) * 100.0 / NULLIF(SUM(f.fga), 0) AS DECIMAL(5,2)) AS field_goal_pct,
        ROW_NUMBER() OVER (
            PARTITION BY t.division
            ORDER BY SUM(f.fgm) * 100.0 / NULLIF(SUM(f.fga), 0) DESC, t.full_name
        ) AS rank_in_div
    FROM dbo.fact_team_game f
    JOIN dbo.dim_team t ON f.team_id = t.team_id
    JOIN dbo.dim_season s ON f.season_id = s.season_id
    WHERE s.season_id % 10000 = 2022
      AND s.season_type = 'Regular Season'
    GROUP BY t.division, t.full_name
)
SELECT division, full_name, total_wins, field_goal_pct, rank_in_div
FROM RankedTeams
WHERE rank_in_div <= 3
ORDER BY division, rank_in_div;
GO

-- Q08
SELECT
    CAST(s.season_id % 10000 AS VARCHAR(4)) + '-'
        + RIGHT('0' + CAST((s.season_id % 10000 + 1) % 100 AS VARCHAR(2)), 2) AS season_label,
    ROUND(AVG(CASE WHEN f.is_win = 1 THEN f.tov END), 2) AS avg_tov_in_wins,
    ROUND(AVG(CASE WHEN f.is_win = 0 THEN f.tov END), 2) AS avg_tov_in_losses,
    ROUND(AVG(CASE WHEN f.is_win = 0 THEN f.tov END) - AVG(CASE WHEN f.is_win = 1 THEN f.tov END), 2) AS tov_difference
FROM dbo.fact_team_game f
JOIN dbo.dim_season s ON f.season_id = s.season_id
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE d.year_number BETWEEN 2018 AND 2023
GROUP BY s.season_id % 10000
ORDER BY s.season_id % 10000 DESC;
GO

-- Q09
WITH GameTotals AS (
    SELECT f.game_id, MIN(f.date_key) AS date_key, SUM(f.pts) AS total_game_points
    FROM dbo.fact_team_game f
    GROUP BY f.game_id
    HAVING COUNT(*) = 2
       AND COUNT(DISTINCT f.team_id) = 2
       AND MIN(f.date_key) = MAX(f.date_key)
       AND SUM(CAST(f.is_home AS INT)) = 1
)
SELECT TOP 10 g.game_id, d.full_date, g.total_game_points
FROM GameTotals g
JOIN dbo.dim_date d ON g.date_key = d.date_key
ORDER BY g.total_game_points DESC, g.game_id;
GO

-- Q10
SELECT
    t.full_name AS team_name,
    opp.full_name AS opponent_name,
    COUNT(*) AS total_playoff_matches,
    SUM(f.is_win) AS team_wins,
    COUNT(*) - SUM(f.is_win) AS opponent_wins
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_team opp ON f.opponent_id = opp.team_id
JOIN dbo.dim_season s ON f.season_id = s.season_id
WHERE t.abbreviation = 'LAL' AND opp.abbreviation = 'BOS'
  AND s.season_type = 'Playoffs'
GROUP BY t.full_name, opp.full_name;
GO

-- Q11
SELECT TOP 5
    a.arena_name,
    a.city,
    COUNT(*) AS home_games_hosted,
    ROUND(AVG(f.pts), 2) AS avg_home_pts
FROM dbo.fact_team_game f
JOIN dbo.dim_arena a ON f.arena_key = a.arena_key
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE f.is_home = 1
  AND d.year_number BETWEEN 2015 AND 2023
GROUP BY a.arena_name, a.city
HAVING COUNT(*) >= 50
ORDER BY avg_home_pts DESC;
GO

-- Q12
SELECT
    d.year_number,
    d.quarter_number,
    CASE WHEN d.is_weekend = 1 THEN 'Weekend' ELSE 'Weekday' END AS day_type,
    COUNT(DISTINCT f.game_id) AS total_games,
    ROUND(AVG(f.pts), 2) AS avg_pts_per_team
FROM dbo.fact_team_game f
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE d.year_number >= 2020
GROUP BY d.year_number, d.quarter_number, d.is_weekend
ORDER BY d.year_number DESC, d.quarter_number, d.is_weekend;
GO

-- Q13
SELECT TOP 10
    t.full_name,
    ROUND(AVG(f.pts_fast_break), 2) AS avg_fast_break_pts,
    ROUND(AVG(f.pts), 2) AS avg_total_pts,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS win_rate_pct
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_season s ON f.season_id = s.season_id
WHERE s.season_id % 10000 = 2022
GROUP BY t.full_name
ORDER BY avg_fast_break_pts DESC;
GO

-- Q14
WITH InternationalAppearances AS (
    SELECT DISTINCT pg.game_id, pg.team_id, pg.player_id
    FROM dbo.player_game pg
    JOIN dbo.dim_player p ON pg.player_id = p.player_id
    JOIN dbo.fact_team_game f ON pg.game_id = f.game_id AND pg.team_id = f.team_id
    WHERE NULLIF(LTRIM(RTRIM(p.country)), '') IS NOT NULL
      AND UPPER(LTRIM(RTRIM(p.country))) NOT IN ('USA', 'UNKNOWN')
), InternationalPlayers AS (
    SELECT team_id, COUNT(DISTINCT player_id) AS total_international_players
    FROM InternationalAppearances
    GROUP BY team_id
), InternationalTeamGames AS (
    SELECT DISTINCT game_id, team_id FROM InternationalAppearances
)
SELECT TOP 10
    t.full_name AS team_name,
    ip.total_international_players,
    COUNT(*) AS matches_with_int_players,
    SUM(f.is_win) AS wins_with_int_players,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS team_win_rate_pct
FROM InternationalTeamGames ig
JOIN dbo.fact_team_game f ON ig.game_id = f.game_id AND ig.team_id = f.team_id
JOIN dbo.dim_team t ON ig.team_id = t.team_id
JOIN InternationalPlayers ip ON ig.team_id = ip.team_id
GROUP BY t.team_id, t.full_name, ip.total_international_players
ORDER BY ip.total_international_players DESC, t.team_id;
GO

-- Q15
SELECT
    d.year_number,
    t.conference AS team_conference,
    COUNT(*) AS total_interconference_games,
    SUM(f.is_win) AS total_wins,
    CAST(SUM(f.is_win) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS win_rate_pct,
    ROUND(AVG(CAST(f.plus_minus AS DECIMAL(18,4))), 2) AS avg_plus_minus
FROM dbo.fact_team_game f
JOIN dbo.dim_team t ON f.team_id = t.team_id
JOIN dbo.dim_team opp ON f.opponent_id = opp.team_id
JOIN dbo.dim_date d ON f.date_key = d.date_key
WHERE t.conference <> opp.conference
  AND d.year_number BETWEEN 2018 AND 2023
GROUP BY d.year_number, t.conference
ORDER BY d.year_number DESC, t.conference;
GO
