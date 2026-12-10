-- @block
USE hello_dbms;

-- @block
SELECT SUM(Population)
FROM world;

-- @block
WITH continents AS (
    SELECT
        Country,
        Population,
        CASE
            WHEN TRIM(Region) IN (
                'WESTERN EUROPE',
                'EASTERN EUROPE',
                'BALTICS'
            )
            OR Country IN (
                'Russia',
                'Belarus',
                'Ukraine',
                'Moldova'
            ) THEN 'Europe'

            WHEN TRIM(Region) IN (
                'ASIA (EX. NEAR EAST)',
                'NEAR EAST',
                'C.W. OF IND. STATES'
            ) THEN 'Asia'

            WHEN TRIM(Region) IN (
                'NORTHERN AFRICA',
                'SUB-SAHARAN AFRICA'
            ) THEN 'Africa'

            WHEN TRIM(Region) IN (
                'NORTHERN AMERICA',
                'LATIN AMER. & CARIB'
            ) THEN 'America'

            WHEN TRIM(Region) = 'OCEANIA'
                THEN 'Oceania'
        END AS Continent
    FROM world
)
SELECT Continent, SUM(Population)
FROM continents
GROUP BY Continent;

-- @block
WITH continents AS (
    SELECT
        Country,
        Population,
        `GDP ($ per capita)`,
        CASE
            WHEN TRIM(Region) IN (
                'WESTERN EUROPE',
                'EASTERN EUROPE',
                'BALTICS'
            )
            OR Country IN (
                'Russia',
                'Belarus',
                'Ukraine',
                'Moldova'
            ) THEN 'Europe'

            WHEN TRIM(Region) IN (
                'ASIA (EX. NEAR EAST)',
                'NEAR EAST',
                'C.W. OF IND. STATES'
            ) THEN 'Asia'

            WHEN TRIM(Region) IN (
                'NORTHERN AFRICA',
                'SUB-SAHARAN AFRICA'
            ) THEN 'Africa'

            WHEN TRIM(Region) IN (
                'NORTHERN AMERICA',
                'LATIN AMER. & CARIB'
            ) THEN 'America'

            WHEN TRIM(Region) = 'OCEANIA'
                THEN 'Oceania'
        END AS Continent
    FROM world
)
SELECT Continent, SUM(`GDP ($ per capita)`* Population)
FROM continents
GROUP BY Continent;

-- @block
WITH continents AS (
    SELECT
        Country,
        Population,
        `GDP ($ per capita)`,
        CASE
            WHEN TRIM(Region) IN (
                'WESTERN EUROPE',
                'EASTERN EUROPE',
                'BALTICS'
            )
            OR Country IN (
                'Russia',
                'Belarus',
                'Ukraine',
                'Moldova'
            ) THEN 'Europe'

            WHEN TRIM(Region) IN (
                'ASIA (EX. NEAR EAST)',
                'NEAR EAST',
                'C.W. OF IND. STATES'
            ) THEN 'Asia'

            WHEN TRIM(Region) IN (
                'NORTHERN AFRICA',
                'SUB-SAHARAN AFRICA'
            ) THEN 'Africa'

            WHEN TRIM(Region) IN (
                'NORTHERN AMERICA',
                'LATIN AMER. & CARIB'
            ) THEN 'America'

            WHEN TRIM(Region) = 'OCEANIA'
                THEN 'Oceania'
        END AS Continent
    FROM world
)
SELECT Continent, SUM(`GDP ($ per capita)`* Population)
FROM continents
WHERE Continent = 'Africa'
GROUP BY Continent;

-- @block
SELECT COUNT(Country)
FROM world
WHERE `Area (sq. mi.)`>= 1000000;

-- @block
SELECT Country, Population
FROM world
WHERE Country IN ('Estonia', 'Latvia', 'Lithuania');

-- @block
WITH continents AS (
    SELECT
        Country,
    
        CASE
            WHEN TRIM(Region) IN (
                'WESTERN EUROPE',
                'EASTERN EUROPE',
                'BALTICS'
            )
            OR Country IN (
                'Russia',
                'Belarus',
                'Ukraine',
                'Moldova'
            ) THEN 'Europe'

            WHEN TRIM(Region) IN (
                'ASIA (EX. NEAR EAST)',
                'NEAR EAST',
                'C.W. OF IND. STATES'
            ) THEN 'Asia'

            WHEN TRIM(Region) IN (
                'NORTHERN AFRICA',
                'SUB-SAHARAN AFRICA'
            ) THEN 'Africa'

            WHEN TRIM(Region) IN (
                'NORTHERN AMERICA',
                'LATIN AMER. & CARIB'
            ) THEN 'America'

            WHEN TRIM(Region) = 'OCEANIA'
                THEN 'Oceania'
        END AS Continent
    FROM world
)

SELECT continent, COUNT(Country)
FROM continents
GROUP BY continent;

-- @block
WITH continents AS (
    SELECT
        Country,
        Population,
        CASE
            WHEN TRIM(Region) IN (
                'WESTERN EUROPE',
                'EASTERN EUROPE',
                'BALTICS'
            )
            OR Country IN (
                'Russia',
                'Belarus',
                'Ukraine',
                'Moldova'
            ) THEN 'Europe'

            WHEN TRIM(Region) IN (
                'ASIA (EX. NEAR EAST)',
                'NEAR EAST',
                'C.W. OF IND. STATES'
            ) THEN 'Asia'

            WHEN TRIM(Region) IN (
                'NORTHERN AFRICA',
                'SUB-SAHARAN AFRICA'
            ) THEN 'Africa'

            WHEN TRIM(Region) IN (
                'NORTHERN AMERICA',
                'LATIN AMER. & CARIB'
            ) THEN 'America'

            WHEN TRIM(Region) = 'OCEANIA'
                THEN 'Oceania'
        END AS Continent
    FROM world
)
SELECT Continent, SUM(Population) AS Total_population
FROM continents
GROUP BY Continent
HAVING SUM(Population) >= 100000000;
