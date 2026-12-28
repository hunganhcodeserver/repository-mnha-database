
-- ==========================================
-- 1. THEM DU LIEU DAN SO NHIEU QUOC GIA
-- ==========================================

UPDATE world SET population = 68000000 WHERE name = 'France';
UPDATE world SET population = 84000000 WHERE name = 'Germany';
UPDATE world SET population = 59000000 WHERE name = 'Italy';
UPDATE world SET population = 48000000 WHERE name = 'Spain';
UPDATE world SET population = 67000000 WHERE name = 'United Kingdom';
UPDATE world SET population = 38000000 WHERE name = 'Poland';
UPDATE world SET population = 19000000 WHERE name = 'Romania';
UPDATE world SET population = 10500000 WHERE name = 'Sweden';
UPDATE world SET population = 5500000 WHERE name = 'Norway';

UPDATE world SET population = 1410000000 WHERE name = 'China';
UPDATE world SET population = 1420000000 WHERE name = 'India';
UPDATE world SET population = 124000000 WHERE name = 'Japan';
UPDATE world SET population = 52000000 WHERE name = 'South Korea';
UPDATE world SET population = 100000000 WHERE name = 'Vietnam';
UPDATE world SET population = 277000000 WHERE name = 'Indonesia';
UPDATE world SET population = 115000000 WHERE name = 'Philippines';
UPDATE world SET population = 71000000 WHERE name = 'Thailand';

UPDATE world SET population = 335000000 WHERE name = 'United States';
UPDATE world SET population = 40000000 WHERE name = 'Canada';
UPDATE world SET population = 130000000 WHERE name = 'Mexico';
UPDATE world SET population = 216000000 WHERE name = 'Brazil';
UPDATE world SET population = 46000000 WHERE name = 'Argentina';
UPDATE world SET population = 19600000 WHERE name = 'Chile';

UPDATE world SET population = 112000000 WHERE name = 'Egypt';
UPDATE world SET population = 223000000 WHERE name = 'Nigeria';
UPDATE world SET population = 60000000 WHERE name = 'South Africa';
UPDATE world SET population = 55000000 WHERE name = 'Kenya';
UPDATE world SET population = 37000000 WHERE name = 'Morocco';

UPDATE world SET population = 26000000 WHERE name = 'Australia';
UPDATE world SET population = 5100000 WHERE name = 'New Zealand';

-- ==========================================
-- 2. TRUY VAN DAN SO PHAP
-- ==========================================

SELECT population
FROM world
WHERE name = 'France';

-- ==========================================
-- 3. TRUY VAN DAN SO NHIEU QUOC GIA
-- ==========================================

SELECT name, population
FROM world
ORDER BY population DESC;
