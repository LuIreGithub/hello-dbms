-- @block
USE hello_dbms;

-- @block
SELECT Country, Population
FROM world
WHERE Population > (
    SELECT Population
    FROM world
    WHERE Country = 'Russia'
);

-- @block
SELECT Country, Population
FROM world
WHERE Population > (
    SELECT Population
    FROM world
    WHERE Country = 'Russia'
);

-- @block
SELECT Country, `GDP ($ per capita)` AS GDP_per_capita
FROM world
WHERE TRIM(Region) IN ('WESTERN EUROPE', 'EASTERN EUROPE')
AND `GDP ($ per capita)` > (
    SELECT `GDP ($ per capita)`
    FROM world
    WHERE Country = 'Italy'
);

-- @block
SELECT Country, Population
FROM world
WHERE Population > (
    SELECT Population
    FROM world
    WHERE Country = 'United Kingdom'
)
AND Population < (
    SELECT Population
    FROM world
    WHERE Country = 'Germany'
);

-- @block
SELECT
    Country,
    ROUND(
        Population * 100.0 / (
            SELECT Population
            FROM world
            WHERE Country = 'Germany'
        ), 2
    ) AS percentage
FROM world
WHERE TRIM(Region) IN ('WESTERN EUROPE', 'EASTERN EUROPE');

-- @block
SELECT Region, Country, `Area (sq. mi.)`
FROM world AS w1
WHERE `Area (sq. mi.)` = (
    SELECT MAX(`Area (sq. mi.)`)
    FROM world AS w2
    WHERE w2.Region = w1.Region
);

-- @block
SELECT DISTINCT Region
FROM world
ORDER BY Region;

-- @block
SELECT Country, Region
FROM world
WHERE TRIM(Region) = 'C.W. OF IND. STATES'
ORDER BY Country;

-- @block
WITH continents AS (
    SELECT
        Country,
        `Area (sq. mi.)` AS Area,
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

SELECT Continent, Country, Area
FROM continents AS c1
WHERE Area = (
    SELECT MAX(Area)
    FROM continents AS c2
    WHERE c2.Continent = c1.Continent
)
ORDER BY Continent;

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

SELECT Continent
FROM continents
GROUP BY Continent
HAVING MAX(Population) <= 25000000;
