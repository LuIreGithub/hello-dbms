CREATE DATABASE IF NOT EXISTS hello_dbms;

-- @block
USE hello_dbms;

-- @block
UPDATE world SET Country = TRIM(Country);

-- @block
SELECT population, Country FROM world WHERE Country = 'Germany';

-- @block
SELECT Country, Population
FROM world
WHERE Country IN ('Sweden', 'Norway', 'Denmark');

-- @block
SELECT Country, `Area (sq. mi.)`
FROM world
WHERE `Area (sq. mi.)` > 200000
AND `Area (sq. mi.)` < 300000;
