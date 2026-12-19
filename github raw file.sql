-- football_2627: 2026-27 football league standings (MySQL / MariaDB)
-- Tables : competitions, team_standings
-- Views  : v_cross_league_ppg, v_ucl_vs_domestic, one performance view per league
-- WARNING: the next line DROPS any existing database named football_2627.
--          Rename the database below if you already have one with that name.

DROP DATABASE IF EXISTS football_2627;
CREATE DATABASE football_2627 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE football_2627;

-- 1. Dimension Table: Competitions
CREATE TABLE competitions (
    competition_id VARCHAR(20) PRIMARY KEY,
    competition_name VARCHAR(100) NOT NULL,
    season VARCHAR(20) NOT NULL,
    country_or_region VARCHAR(50) NOT NULL,
    format_type VARCHAR(50) NOT NULL,
    total_clubs INT NOT NULL
);


INSERT INTO competitions VALUES
('EPL_2627', 'Premier League', '2026-27', 'England', 'Domestic League', 20),
('LAL_2627', 'La Liga', '2026-27', 'Spain', 'Domestic League', 20),
('BUN_2627', 'Bundesliga', '2026-27', 'Germany', 'Domestic League', 18),
('UCL_2627', 'UEFA Champions League', '2026-27', 'Europe', 'League Phase', 36),
('SER_2627', 'Serie A', '2026-27', 'Italy', 'Domestic League', 20),
('SPL_2627', 'Saudi Pro League', '2026-27', 'Saudi Arabia', 'Domestic League', 18),
('TSL_2627', 'Süper Lig', '2026-27', 'Turkey', 'Domestic League', 18);

-- 2. Fact Table: Team Standings
-- Note: goals_for and goals_against allow NULL where a source reported W/D/L/GD/Pts without GF/GA splits.
CREATE TABLE team_standings (
    standing_id INT AUTO_INCREMENT PRIMARY KEY,
    competition_id VARCHAR(20) NOT NULL,
    as_of_date DATE NOT NULL,
    position_rank INT NOT NULL,
    team_name VARCHAR(100) NOT NULL,
    played INT NOT NULL,
    won INT NOT NULL,
    drawn INT NOT NULL,
    lost INT NOT NULL,
    goals_for INT NULL,
    goals_against INT NULL,
    goal_diff INT NOT NULL,
    points INT NOT NULL,
    CONSTRAINT fk_competition FOREIGN KEY (competition_id) REFERENCES competitions(competition_id),
    CONSTRAINT uq_comp_team UNIQUE (competition_id, team_name)
);

-- Batch 1: 2026-27 Premier League (All 20 Clubs, as of 2026-12-14)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('EPL_2627', '2026-12-14', 1, 'Arsenal', 15, 10, 4, 1, NULL, NULL, 13, 34),
('EPL_2627', '2026-12-14', 2, 'Manchester City', 15, 8, 4, 3, NULL, NULL, 10, 28),
('EPL_2627', '2026-12-14', 3, 'Brighton and Hove Albion', 15, 8, 3, 4, NULL, NULL, 17, 27),
('EPL_2627', '2026-12-14', 4, 'Liverpool', 15, 7, 5, 3, NULL, NULL, 6, 26),
('EPL_2627', '2026-12-14', 5, 'Brentford', 15, 6, 7, 2, NULL, NULL, 15, 25),
('EPL_2627', '2026-12-14', 6, 'Leeds United', 15, 6, 6, 3, NULL, NULL, 7, 24),
('EPL_2627', '2026-12-14', 7, 'Chelsea', 15, 7, 2, 6, NULL, NULL, 3, 23),
('EPL_2627', '2026-12-14', 8, 'Aston Villa', 15, 5, 7, 3, NULL, NULL, 3, 22),
('EPL_2627', '2026-12-14', 9, 'Newcastle United', 15, 6, 4, 5, NULL, NULL, 1, 22),
('EPL_2627', '2026-12-14', 10, 'Bournemouth', 15, 6, 4, 5, NULL, NULL, 0, 22),
('EPL_2627', '2026-12-14', 11, 'Hull City', 14, 5, 6, 3, NULL, NULL, 5, 21),
('EPL_2627', '2026-12-14', 12, 'Tottenham Hotspur', 14, 5, 5, 4, NULL, NULL, 3, 20),
('EPL_2627', '2026-12-14', 13, 'Everton', 15, 4, 6, 5, NULL, NULL, -4, 18),
('EPL_2627', '2026-12-14', 14, 'Nottingham Forest', 15, 3, 6, 6, NULL, NULL, -5, 15),
('EPL_2627', '2026-12-14', 15, 'Coventry City', 15, 5, 0, 10, NULL, NULL, -16, 15),
('EPL_2627', '2026-12-14', 16, 'Fulham', 15, 2, 7, 6, NULL, NULL, -5, 13),
('EPL_2627', '2026-12-14', 17, 'Sunderland', 15, 3, 4, 8, NULL, NULL, -11, 13),
('EPL_2627', '2026-12-14', 18, 'Ipswich Town', 15, 3, 3, 9, NULL, NULL, -13, 12),
('EPL_2627', '2026-12-14', 19, 'Manchester United', 15, 2, 5, 8, NULL, NULL, -13, 11),
('EPL_2627', '2026-12-14', 20, 'Crystal Palace', 15, 3, 2, 10, NULL, NULL, -16, 11);

-- Batch 2: 2026-27 Bundesliga (All 18 Clubs, as of 2026-12-13)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('BUN_2627', '2026-12-13', 1, 'Borussia Dortmund', 13, 9, 3, 1, 23, 11, 12, 30),
('BUN_2627', '2026-12-13', 2, 'Bayer 04 Leverkusen', 13, 9, 1, 3, 32, 19, 13, 28),
('BUN_2627', '2026-12-13', 3, 'SC Freiburg', 13, 8, 3, 2, 28, 14, 14, 27),
('BUN_2627', '2026-12-13', 4, 'FC Bayern München', 13, 7, 5, 1, 32, 13, 19, 26),
('BUN_2627', '2026-12-13', 5, 'RB Leipzig', 13, 7, 1, 5, 36, 23, 13, 22),
('BUN_2627', '2026-12-13', 6, 'Eintracht Frankfurt', 13, 5, 5, 3, 22, 25, -3, 20),
('BUN_2627', '2026-12-13', 7, 'SV Werder Bremen', 13, 5, 4, 4, 25, 23, 2, 19),
('BUN_2627', '2026-12-13', 8, 'SV Elversberg', 13, 6, 1, 6, 26, 27, -1, 19),
('BUN_2627', '2026-12-13', 9, 'FC Augsburg', 13, 5, 3, 5, 31, 25, 6, 18),
('BUN_2627', '2026-12-13', 10, 'VfB Stuttgart', 13, 5, 2, 6, 21, 23, -2, 17),
('BUN_2627', '2026-12-13', 11, '1. FC Köln', 13, 4, 4, 5, 20, 18, 2, 16),
('BUN_2627', '2026-12-13', 12, '1. FSV Mainz 05', 13, 5, 1, 7, 25, 28, -3, 16),
('BUN_2627', '2026-12-13', 13, 'TSG Hoffenheim', 13, 5, 1, 7, 20, 24, -4, 16),
('BUN_2627', '2026-12-13', 14, 'Hamburger SV', 13, 5, 1, 7, 13, 28, -15, 16),
('BUN_2627', '2026-12-13', 15, 'SC Paderborn 07', 13, 3, 4, 6, 17, 21, -4, 13),
('BUN_2627', '2026-12-13', 16, 'FC Schalke 04', 13, 2, 4, 7, 9, 21, -12, 10),
('BUN_2627', '2026-12-13', 17, '1. FC Union Berlin', 13, 1, 4, 8, 11, 32, -21, 7),
('BUN_2627', '2026-12-13', 18, 'Borussia Mönchengladbach', 13, 1, 3, 9, 18, 34, -16, 6);

-- Batch 3: 2026-27 UEFA Champions League League Phase (All 36 Clubs, Matchday 6)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('UCL_2627', '2026-12-15', 1, 'Real Madrid', 6, 6, 0, 0, 22, 10, 12, 18),
('UCL_2627', '2026-12-15', 2, 'Barcelona', 6, 5, 0, 1, 20, 8, 12, 15),
('UCL_2627', '2026-12-15', 3, 'Paris Saint-Germain', 6, 4, 2, 0, 23, 8, 15, 14),
('UCL_2627', '2026-12-15', 4, 'Como', 6, 4, 1, 1, 20, 6, 14, 13),
('UCL_2627', '2026-12-15', 5, 'Real Betis', 6, 4, 1, 1, 10, 6, 4, 13),
('UCL_2627', '2026-12-15', 6, 'Borussia Dortmund', 6, 4, 1, 1, 10, 7, 3, 13),
('UCL_2627', '2026-12-15', 7, 'Liverpool', 6, 4, 0, 2, 18, 12, 6, 12),
('UCL_2627', '2026-12-15', 8, 'Sporting CP', 6, 3, 2, 1, 10, 6, 4, 11),
('UCL_2627', '2026-12-15', 9, 'Arsenal', 6, 3, 2, 1, 11, 8, 3, 11),
('UCL_2627', '2026-12-15', 10, 'Aston Villa', 6, 3, 1, 2, 13, 8, 5, 10),
('UCL_2627', '2026-12-15', 11, 'Manchester City', 6, 3, 1, 2, 15, 11, 4, 10),
('UCL_2627', '2026-12-15', 12, 'Galatasaray', 6, 3, 1, 2, 12, 12, 0, 10),
('UCL_2627', '2026-12-15', 13, 'Inter Milan', 6, 3, 0, 3, 11, 8, 3, 9),
('UCL_2627', '2026-12-15', 14, 'Porto', 6, 3, 0, 3, 9, 8, 1, 9),
('UCL_2627', '2026-12-15', 15, 'Club Brugge', 6, 3, 0, 3, 12, 12, 0, 9),
('UCL_2627', '2026-12-15', 16, 'Villarreal', 6, 3, 0, 3, 13, 16, -3, 9),
('UCL_2627', '2026-12-15', 17, 'Fenerbahçe', 6, 2, 3, 1, 9, 13, -4, 9),
('UCL_2627', '2026-12-15', 18, 'Bayern Munich', 6, 2, 2, 2, 16, 12, 4, 8),
('UCL_2627', '2026-12-15', 19, 'Atlético Madrid', 6, 2, 2, 2, 7, 6, 1, 8),
('UCL_2627', '2026-12-15', 20, 'Manchester United', 6, 2, 2, 2, 11, 11, 0, 8),
('UCL_2627', '2026-12-15', 21, 'Shakhtar Donetsk', 6, 2, 1, 3, 7, 5, 2, 7),
('UCL_2627', '2026-12-15', 22, 'LASK', 6, 2, 1, 3, 12, 12, 0, 7),
('UCL_2627', '2026-12-15', 23, 'VfB Stuttgart', 6, 2, 1, 3, 7, 7, 0, 7),
('UCL_2627', '2026-12-15', 24, 'Viking', 6, 2, 1, 3, 12, 14, -2, 7),
('UCL_2627', '2026-12-15', 25, 'Napoli', 6, 2, 1, 3, 10, 14, -4, 7),
('UCL_2627', '2026-12-15', 26, 'RB Leipzig', 6, 2, 1, 3, 9, 13, -4, 7),
('UCL_2627', '2026-12-15', 27, 'Lille', 6, 2, 1, 3, 7, 11, -4, 7),
('UCL_2627', '2026-12-15', 28, 'Bodø/Glimt', 6, 2, 1, 3, 5, 13, -8, 7),
('UCL_2627', '2026-12-15', 29, 'Roma', 6, 1, 3, 2, 12, 10, 2, 6),
('UCL_2627', '2026-12-15', 30, 'Lens', 6, 2, 0, 4, 9, 19, -10, 6),
('UCL_2627', '2026-12-15', 31, 'PSV Eindhoven', 6, 1, 2, 3, 5, 10, -5, 5),
('UCL_2627', '2026-12-15', 32, 'Slavia Prague', 6, 1, 1, 4, 10, 13, -3, 4),
('UCL_2627', '2026-12-15', 33, 'AEK Athens', 6, 1, 1, 4, 8, 15, -7, 4),
('UCL_2627', '2026-12-15', 34, 'Feyenoord', 6, 1, 0, 5, 6, 15, -9, 3),
('UCL_2627', '2026-12-15', 35, 'Sabah', 6, 1, 0, 5, 7, 18, -11, 3),
('UCL_2627', '2026-12-15', 36, 'Slovan Bratislava', 6, 0, 0, 6, 1, 22, -21, 0);

-- Batch 4: 2026-27 Saudi Pro League (All 18 Clubs, as of 2026-12-12)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('SPL_2627', '2026-12-12', 1, 'Al-Hilal', 14, 12, 1, 1, 40, 12, 28, 37),
('SPL_2627', '2026-12-12', 2, 'Al-Nassr', 15, 12, 1, 2, 33, 15, 18, 37),
('SPL_2627', '2026-12-12', 3, 'Al-Qadsiah', 15, 11, 1, 3, 36, 14, 22, 34),
('SPL_2627', '2026-12-12', 4, 'Al-Ahli', 15, 10, 1, 4, 37, 23, 14, 31),
('SPL_2627', '2026-12-12', 5, 'Al-Ittihad', 14, 8, 5, 1, 25, 14, 11, 29),
('SPL_2627', '2026-12-12', 6, 'Neom', 15, 7, 2, 6, 19, 14, 5, 23),
('SPL_2627', '2026-12-12', 7, 'Al-Ettifaq', 15, 6, 4, 5, 21, 22, -1, 22),
('SPL_2627', '2026-12-12', 8, 'Al-Shabab', 14, 5, 5, 4, 23, 17, 6, 20),
('SPL_2627', '2026-12-12', 9, 'Al-Kholood', 15, 5, 5, 5, 25, 31, -6, 20),
('SPL_2627', '2026-12-12', 10, 'Al-Diriyah', 15, 4, 5, 6, 13, 19, -6, 17),
('SPL_2627', '2026-12-12', 11, 'Al-Khaleej', 15, 3, 7, 5, 18, 26, -8, 16),
('SPL_2627', '2026-12-12', 12, 'Al-Fayha', 15, 3, 6, 6, 20, 24, -4, 15),
('SPL_2627', '2026-12-12', 13, 'Al-Faisaly', 15, 3, 5, 7, 19, 29, -10, 14),
('SPL_2627', '2026-12-12', 14, 'Al-Hazem', 15, 3, 4, 8, 24, 25, -1, 13),
('SPL_2627', '2026-12-12', 15, 'Al-Riyadh', 14, 3, 4, 7, 13, 32, -19, 13),
('SPL_2627', '2026-12-12', 16, 'Al-Fateh', 15, 2, 3, 10, 13, 30, -17, 9),
('SPL_2627', '2026-12-12', 17, 'Al-Taawoun', 15, 1, 6, 8, 9, 24, -15, 9),
('SPL_2627', '2026-12-12', 18, 'Abha', 15, 0, 5, 10, 9, 23, -14, 5);

-- Batch 5: 2026-27 Süper Lig (All 18 Clubs, Matchweek 15)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('TSL_2627', '2026-12-15', 1, 'Galatasaray S.K.', 15, 12, 2, 1, 37, 19, 18, 38),
('TSL_2627', '2026-12-15', 2, 'Trabzonspor', 15, 11, 1, 3, 32, 11, 21, 34),
('TSL_2627', '2026-12-15', 3, 'Beşiktaş J.K.', 15, 10, 2, 3, 37, 18, 19, 32),
('TSL_2627', '2026-12-15', 4, 'Amed SK', 15, 9, 3, 3, 35, 19, 16, 30),
('TSL_2627', '2026-12-15', 5, 'Fenerbahçe SK', 15, 8, 3, 4, 39, 15, 24, 27),
('TSL_2627', '2026-12-15', 6, 'Kasımpaşa S.K.', 15, 7, 6, 2, 23, 16, 7, 27),
('TSL_2627', '2026-12-15', 7, 'Kocaelispor', 15, 8, 3, 4, 20, 14, 6, 27),
('TSL_2627', '2026-12-15', 8, 'İstanbul Başakşehir F.K.', 15, 7, 3, 5, 30, 24, 6, 24),
('TSL_2627', '2026-12-15', 9, 'Çaykur Rizespor', 15, 7, 2, 6, 22, 21, 1, 23),
('TSL_2627', '2026-12-15', 10, 'Göztepe S.K.', 15, 6, 4, 5, 27, 22, 5, 22),
('TSL_2627', '2026-12-15', 11, 'Çorum FK', 15, 5, 1, 9, 23, 33, -10, 16),
('TSL_2627', '2026-12-15', 12, 'Gençlerbirliği S.K.', 15, 4, 3, 8, 15, 26, -11, 15),
('TSL_2627', '2026-12-15', 13, 'Erzurumspor F.K.', 15, 4, 3, 8, 12, 24, -12, 15),
('TSL_2627', '2026-12-15', 14, 'Konyaspor', 15, 4, 2, 9, 13, 22, -9, 14),
('TSL_2627', '2026-12-15', 15, 'Alanyaspor', 15, 3, 4, 8, 13, 25, -12, 13),
('TSL_2627', '2026-12-15', 16, 'Samsunspor', 15, 4, 1, 10, 19, 36, -17, 13),
('TSL_2627', '2026-12-15', 17, 'Gaziantep F.K.', 15, 2, 2, 11, 11, 27, -16, 8),
('TSL_2627', '2026-12-15', 18, 'Eyüpspor', 15, 1, 1, 13, 4, 40, -36, 4);

-- Batch 6: 2026-27 La Liga (All 20 Clubs, Matchweek 17)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('LAL_2627', '2026-12-15', 1, 'Barcelona', 17, 16, 0, 1, 68, 18, 50, 48),
('LAL_2627', '2026-12-15', 2, 'Real Madrid', 17, 13, 1, 3, 44, 14, 30, 40),
('LAL_2627', '2026-12-15', 3, 'Atletico Madrid', 17, 11, 2, 4, 37, 22, 15, 35),
('LAL_2627', '2026-12-15', 4, 'Real Betis', 16, 9, 4, 3, 28, 23, 5, 31),
('LAL_2627', '2026-12-15', 5, 'Sevilla', 16, 7, 5, 4, 28, 23, 5, 26),
('LAL_2627', '2026-12-15', 6, 'Real Sociedad', 17, 8, 1, 8, 28, 34, -6, 25),
('LAL_2627', '2026-12-15', 7, 'Athletic Bilbao', 16, 6, 6, 4, 26, 17, 9, 24),
('LAL_2627', '2026-12-15', 8, 'Villarreal', 16, 7, 3, 6, 26, 20, 6, 24),
('LAL_2627', '2026-12-15', 9, 'Alaves', 16, 5, 6, 5, 25, 24, 1, 21),
('LAL_2627', '2026-12-15', 10, 'Racing de Santander', 16, 6, 3, 7, 25, 36, -11, 21),
('LAL_2627', '2026-12-15', 11, 'Deportivo La Coruna', 16, 4, 7, 5, 20, 24, -4, 19),
('LAL_2627', '2026-12-15', 12, 'Osasuna', 16, 5, 4, 7, 16, 29, -13, 19),
('LAL_2627', '2026-12-15', 13, 'Rayo Vallecano', 16, 5, 3, 8, 18, 30, -12, 18),
('LAL_2627', '2026-12-15', 14, 'Espanyol', 15, 4, 5, 6, 16, 16, 0, 17),
('LAL_2627', '2026-12-15', 15, 'Valencia', 16, 4, 5, 7, 15, 23, -8, 17),
('LAL_2627', '2026-12-15', 16, 'Celta Vigo', 15, 2, 7, 6, 13, 18, -5, 13),
('LAL_2627', '2026-12-15', 17, 'Levante', 16, 2, 7, 7, 22, 30, -8, 13),
('LAL_2627', '2026-12-15', 18, 'Getafe', 16, 3, 4, 9, 8, 26, -18, 13),
('LAL_2627', '2026-12-15', 19, 'Elche', 16, 2, 6, 8, 17, 26, -9, 12),
('LAL_2627', '2026-12-15', 20, 'Malaga', 16, 0, 5, 11, 13, 40, -27, 5);

-- Batch 7: 2026-27 Serie A (All 20 Clubs, Matchday 15)
INSERT INTO team_standings
(competition_id, as_of_date, position_rank, team_name, played, won, drawn, lost, goals_for, goals_against, goal_diff, points)
VALUES
('SER_2627', '2026-12-13', 1, 'Lazio', 15, 12, 3, 0, 34, 13, 21, 39),
('SER_2627', '2026-12-13', 2, 'Inter Milan', 15, 10, 4, 1, 43, 24, 19, 34),
('SER_2627', '2026-12-13', 3, 'AC Milan', 15, 10, 4, 1, 31, 15, 16, 34),
('SER_2627', '2026-12-13', 4, 'AS Roma', 15, 10, 3, 2, 41, 14, 27, 33),
('SER_2627', '2026-12-13', 5, 'Como', 15, 10, 2, 3, 25, 13, 12, 32),
('SER_2627', '2026-12-13', 6, 'Frosinone', 15, 8, 3, 4, 35, 26, 9, 27),
('SER_2627', '2026-12-13', 7, 'Juventus', 15, 7, 3, 5, 24, 17, 7, 24),
('SER_2627', '2026-12-13', 8, 'Bologna', 15, 6, 4, 5, 19, 17, 2, 22),
('SER_2627', '2026-12-13', 9, 'Atalanta BC', 15, 6, 4, 5, 28, 27, 1, 22),
('SER_2627', '2026-12-13', 10, 'Napoli', 15, 5, 5, 5, 20, 16, 4, 20),
('SER_2627', '2026-12-13', 11, 'Genoa', 15, 5, 2, 8, 15, 25, -10, 17),
('SER_2627', '2026-12-13', 12, 'Cagliari', 15, 5, 2, 8, 11, 21, -10, 17),
('SER_2627', '2026-12-13', 13, 'Torino', 15, 4, 4, 7, 21, 25, -4, 16),
('SER_2627', '2026-12-13', 14, 'Monza', 15, 5, 1, 9, 24, 30, -6, 16),
('SER_2627', '2026-12-13', 15, 'Lecce', 15, 4, 1, 10, 14, 28, -14, 13),
('SER_2627', '2026-12-13', 16, 'Fiorentina', 15, 3, 3, 9, 20, 31, -11, 12),
('SER_2627', '2026-12-13', 17, 'Sassuolo', 15, 3, 3, 9, 18, 33, -15, 12),
('SER_2627', '2026-12-13', 18, 'Parma', 15, 3, 2, 10, 11, 26, -15, 11),
('SER_2627', '2026-12-13', 19, 'Venezia', 15, 3, 2, 10, 10, 26, -16, 11),
('SER_2627', '2026-12-13', 20, 'Udinese', 15, 2, 3, 10, 16, 33, -17, 9);


-- Standardise club names so the same club matches across competitions
-- (needed for the domestic-vs-Champions-League comparison).
-- Safe-update mode is switched off for these statements and restored after.

SET @old_safe_updates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;

UPDATE team_standings SET team_name = 'Atlético Madrid' WHERE team_name LIKE 'Atletico Madrid%';
UPDATE team_standings SET team_name = 'Bayern Munich'   WHERE team_name LIKE '%Bayern%';
UPDATE team_standings SET team_name = 'Roma'            WHERE team_name = 'AS Roma';
UPDATE team_standings SET team_name = 'Fenerbahçe'      WHERE team_name LIKE 'Fenerbahçe%';
UPDATE team_standings SET team_name = 'Galatasaray'     WHERE team_name = 'Galatasaray S.K.';

-- Derived per-team metrics stored on the table
ALTER TABLE team_standings
    ADD COLUMN ppg DECIMAL(5,2),
    ADD COLUMN gd_per_game DECIMAL(5,2),
    ADD COLUMN win_pct DECIMAL(5,1),
    ADD COLUMN pts_efficiency_pct DECIMAL(5,1);

UPDATE team_standings
SET
    ppg                = ROUND(points / NULLIF(played, 0), 2),
    gd_per_game        = ROUND(goal_diff / NULLIF(played, 0), 2),
    win_pct            = ROUND((won / NULLIF(played, 0)) * 100, 1),
    pts_efficiency_pct = ROUND((points / NULLIF(played * 3, 0)) * 100, 1);

SET SQL_SAFE_UPDATES = @old_safe_updates;

-- Views
-- Cross-league power rankings normalised by points per game (PPG)
CREATE OR REPLACE VIEW v_cross_league_ppg AS
SELECT
    c.competition_name,
    c.country_or_region,
    ts.position_rank,
    ts.team_name,
    ts.played,
    ts.won,
    ts.drawn,
    ts.lost,
    ts.goal_diff,
    ts.points,
    ROUND(ts.points / ts.played, 2) AS ppg,
    ROUND(ts.goal_diff / ts.played, 2) AS gd_per_game
FROM team_standings ts
INNER JOIN competitions c
    ON ts.competition_id = c.competition_id;

-- Domestic league vs UEFA Champions League performance for the same club
CREATE OR REPLACE VIEW v_ucl_vs_domestic AS
SELECT
    dom.team_name,
    c.competition_name AS domestic_league,
    dom.position_rank AS dom_rank,
    ROUND(dom.points / dom.played, 2) AS dom_ppg,
    ucl.position_rank AS ucl_rank,
    ROUND(ucl.points / ucl.played, 2) AS ucl_ppg,
    ROUND((ucl.points / ucl.played) - (dom.points / dom.played), 2) AS ucl_vs_dom_diff
FROM team_standings dom
INNER JOIN team_standings ucl
    ON dom.team_name = ucl.team_name
INNER JOIN competitions c
    ON dom.competition_id = c.competition_id
WHERE dom.competition_id <> 'UCL_2627'
  AND ucl.competition_id = 'UCL_2627';

-- One performance view per competition
CREATE OR REPLACE VIEW v_laliga_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'LAL_2627';

CREATE OR REPLACE VIEW v_epl_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'EPL_2627';

CREATE OR REPLACE VIEW v_bundesliga_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'BUN_2627';

CREATE OR REPLACE VIEW v_ucl_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'UCL_2627';

CREATE OR REPLACE VIEW v_spl_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'SPL_2627';

CREATE OR REPLACE VIEW v_tsl_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'TSL_2627';

CREATE OR REPLACE VIEW v_serie_a_team_performance AS
SELECT
    competition_id,
    position_rank,
    team_name,
    played,
    points,
    ROUND(points / played, 2) AS ppg,
    ROUND(goal_diff / played, 2) AS gd_per_game,
    ROUND((won / played) * 100, 1) AS win_pct,
    ROUND((points / (played * 3)) * 100, 1) AS pts_efficiency_pct
FROM team_standings
WHERE competition_id = 'SER_2627';

-- Data quality checks (each query should return NO rows unless noted)

-- Rows per competition vs expected number of clubs (actual_clubs should equal total_clubs)

SELECT c.competition_id, c.total_clubs, COUNT(t.standing_id) AS actual_clubs
FROM competitions c
LEFT JOIN team_standings t ON c.competition_id = t.competition_id
GROUP BY c.competition_id, c.total_clubs;

-- Duplicate positions within a competition
SELECT competition_id, as_of_date, position_rank, COUNT(*) AS duplicate_count
FROM team_standings
GROUP BY competition_id, as_of_date, position_rank
HAVING COUNT(*) > 1;

-- Duplicate teams within a competition
SELECT competition_id, team_name, COUNT(*) AS total_records
FROM team_standings
GROUP BY competition_id, team_name
HAVING COUNT(*) > 1;

-- played must equal won + drawn + lost
SELECT * FROM team_standings WHERE played <> (won + drawn + lost);

-- points must equal 3 * won + drawn
SELECT * FROM team_standings WHERE points <> ((won * 3) + drawn);

-- goal_diff must equal goals_for - goals_against where both are known
SELECT * FROM team_standings
WHERE goals_for IS NOT NULL AND goals_against IS NOT NULL
  AND goal_diff <> (goals_for - goals_against);

-- Table order must follow points, then goal difference
SELECT a.competition_id, a.position_rank, a.team_name, a.points,
       b.team_name AS next_team, b.points AS next_team_points
FROM team_standings a
JOIN team_standings b
    ON a.competition_id = b.competition_id
   AND a.position_rank + 1 = b.position_rank
WHERE a.points < b.points
   OR (a.points = b.points AND a.goal_diff < b.goal_diff);

-- Missing goal splits per competition (expected: all Premier League rows are NULL)
SELECT
    competition_id,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN goals_for IS NULL OR goals_against IS NULL THEN 1 ELSE 0 END) AS missing_goal_splits
FROM team_standings
GROUP BY competition_id;

-- Total goal difference in a full league should be 0.
-- NOTE: SPL_2627 currently sums to +3 because its clubs have played different
-- numbers of games (14 vs 15), so the figures look like a mixed snapshot.

SELECT competition_id, SUM(goal_diff) AS total_goal_diff
FROM team_standings
GROUP BY competition_id;

-- Example analysis queries
-- Top 10 teams across all competitions by points per game

SELECT * FROM v_cross_league_ppg ORDER BY ppg DESC, gd_per_game DESC LIMIT 10;

-- Clubs doing better in the Champions League than domestically
SELECT * FROM v_ucl_vs_domestic ORDER BY ucl_vs_dom_diff DESC;

-- Clubs doing worse in the Champions League than domestically
SELECT * FROM v_ucl_vs_domestic ORDER BY ucl_vs_dom_diff ASC;

-- Competitiveness: spread of points within each competition
SELECT
    c.competition_name,
    MAX(ts.points) AS leader_points,
    MIN(ts.points) AS bottom_points,
    (MAX(ts.points) - MIN(ts.points)) AS total_spread,
    ROUND(AVG(ts.points), 2) AS avg_points,
    ROUND(STDDEV(ts.points), 2) AS points_std_dev
FROM team_standings ts
INNER JOIN competitions c
    ON ts.competition_id = c.competition_id
GROUP BY c.competition_name
ORDER BY points_std_dev DESC;

-- Full table for one league (change the competition_id as needed)

SELECT position_rank, team_name, played, won, drawn, lost,
       goals_for, goals_against, goal_diff, points
FROM team_standings
WHERE competition_id = 'SPL_2627'
ORDER BY position_rank;

USE football_2627;

SELECT *
FROM team_standings
ORDER BY competition_id, position_rank;
