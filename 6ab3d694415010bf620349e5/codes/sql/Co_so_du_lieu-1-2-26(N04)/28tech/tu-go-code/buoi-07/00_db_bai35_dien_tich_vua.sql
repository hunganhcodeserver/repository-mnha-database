```sql
-- ==========================================
-- 1. TAO DATABASE
-- ==========================================

CREATE DATABASE IF NOT EXISTS test123
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE test123;

-- ==========================================
-- 2. TAO BANG WORLD
-- ==========================================

DROP TABLE IF EXISTS world;

CREATE TABLE world (
    name VARCHAR(100) PRIMARY KEY,
    continent VARCHAR(50),
    area INT,
    population BIGINT,
    gdp BIGINT
);

-- ==========================================
-- 3. THEM 50 QUOC GIA
-- ==========================================

INSERT INTO world (name, continent, area, population, gdp)
VALUES
('Vietnam', 'Asia', 331212, 100000000, 430000000),
('Laos', 'Asia', 236800, 7500000, 15000000),
('Cambodia', 'Asia', 181035, 17000000, 30000000),
('Thailand', 'Asia', 513120, 71000000, 500000000),
('Myanmar', 'Asia', 676578, 55000000, 65000000),
('Malaysia', 'Asia', 330803, 34000000, 400000000),
('Singapore', 'Asia', 734, 6000000, 500000000),
('Indonesia', 'Asia', 1904569, 277000000, 1300000000),
('Philippines', 'Asia', 300000, 115000000, 400000000),
('Japan', 'Asia', 377975, 124000000, 4200000000),
('China', 'Asia', 9596961, 1410000000, 17700000000),
('India', 'Asia', 3287263, 1420000000, 3700000000),
('South Korea', 'Asia', 100210, 52000000, 1700000000),
('North Korea', 'Asia', 120538, 26000000, 28000000),
('Mongolia', 'Asia', 1564116, 3400000, 17000000),

('United Kingdom', 'Europe', 243610, 67000000, 3100000000),
('France', 'Europe', 551695, 68000000, 3000000000),
('Germany', 'Europe', 357022, 84000000, 4400000000),
('Italy', 'Europe', 301340, 59000000, 2200000000),
('Spain', 'Europe', 505990, 48000000, 1600000000),
('Portugal', 'Europe', 92212, 10000000, 290000000),
('Poland', 'Europe', 312696, 38000000, 800000000),
('Romania', 'Europe', 238397, 19000000, 300000000),
('Sweden', 'Europe', 450295, 10500000, 600000000),
('Norway', 'Europe', 385207, 5500000, 580000000),
('Finland', 'Europe', 338455, 5600000, 300000000),
('Greece', 'Europe', 131957, 10400000, 240000000),
('Ukraine', 'Europe', 603500, 37000000, 180000000),

('Egypt', 'Africa', 1002450, 112000000, 400000000),
('Nigeria', 'Africa', 923768, 223000000, 360000000),
('South Africa', 'Africa', 1221037, 60000000, 380000000),
('Kenya', 'Africa', 580367, 55000000, 110000000),
('Gabon', 'Africa', 267668, 2300000, 20000000),
('Burkina Faso', 'Africa', 274200, 22000000, 20000000),
('Morocco', 'Africa', 446550, 37000000, 140000000),
('Ghana', 'Africa', 238533, 34000000, 75000000),

('United States', 'North America', 9833517, 335000000, 27000000000),
('Canada', 'North America', 9984670, 40000000, 2100000000),
('Mexico', 'North America', 1964375, 130000000, 1800000000),
('Cuba', 'North America', 109884, 11000000, 100000000),
('Panama', 'North America', 75417, 4500000, 83000000),

('Brazil', 'South America', 8515767, 216000000, 2100000000),
('Argentina', 'South America', 2780400, 46000000, 640000000),
('Chile', 'South America', 756102, 19600000, 330000000),
('Ecuador', 'South America', 276841, 18000000, 120000000),
('Peru', 'South America', 1285216, 34000000, 270000000),
('Colombia', 'South America', 1141748, 52000000, 360000000),

('Australia', 'Oceania', 7692024, 26000000, 1700000000),
('New Zealand', 'Oceania', 268021, 5100000, 250000000),
('Fiji', 'Oceania', 18274, 930000, 5000000);

-- ==========================================
-- 4. KIEM TRA TOAN BO DU LIEU
-- ==========================================

SELECT * FROM world;

-- ==========================================
-- 5. CAU LENH SQL BAN DANG HOC
-- ==========================================

SELECT name, area
FROM world
WHERE area >= 250000
AND area <= 300000;
```