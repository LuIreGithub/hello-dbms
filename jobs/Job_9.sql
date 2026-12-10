-- @block
USE hello_dbms;

-- @block
DESCRIBE world;

-- @block
-- Exploration des variables à analyser afin de vérifier
-- le format des valeurs et les éventuelles données manquantes.
SELECT Country,
       `Literacy (%)`,
       `Net migration`,
       Birthrate,
       Deathrate,
       `Infant mortality (per 1000 births)`,
       `Arable (%)`,
       `Crops (%)`
FROM world
LIMIT 10;

-- @block
-- Création d'une vue pour préparer les données numériques.
-- Remplacement des virgules par des points, traitement
-- des valeurs vides et conversion en type DECIMAL.

CREATE OR REPLACE VIEW world_clean AS
SELECT
    Country,
    TRIM(Region) AS Region,
    Population,
    CAST(NULLIF(REPLACE(TRIM(`Literacy (%)`), ',', '.'), '') AS DECIMAL(10,2)) AS Literacy,
    CAST(NULLIF(REPLACE(TRIM(`Net migration`), ',', '.'), '') AS DECIMAL(10,2)) AS Net_migration,
    CAST(NULLIF(REPLACE(TRIM(Birthrate), ',', '.'), '') AS DECIMAL(10,2)) AS Birthrate,
    CAST(NULLIF(REPLACE(TRIM(Deathrate), ',', '.'), '') AS DECIMAL(10,2)) AS Deathrate,
    CAST(NULLIF(REPLACE(TRIM(`Infant mortality (per 1000 births)`), ',', '.'), '') AS DECIMAL(10,2)) AS Infant_mortality,
    CAST(NULLIF(REPLACE(TRIM(`Arable (%)`), ',', '.'), '') AS DECIMAL(10,2)) AS Arable,
    CAST(NULLIF(REPLACE(TRIM(`Crops (%)`), ',', '.'), '') AS DECIMAL(10,2)) AS Crops
FROM world;

-- @block
-- Vérification des données après leur conversion.
SELECT *
FROM world_clean
LIMIT 10;

-- @block
-- Comparaison du taux moyen d'alphabétisation par région
-- afin d'identifier les disparités en matière d'éducation.

SELECT Region,
       ROUND(AVG(Literacy), 2) AS Average_literacy
FROM world_clean
GROUP BY Region
ORDER BY Average_literacy DESC;

-- @block
-- Identification des pays ayant les taux de migration nette
-- les plus élevés afin d'étudier leur attractivité migratoire.

SELECT Country,
       Region,
       Net_migration
FROM world_clean
WHERE Net_migration IS NOT NULL
ORDER BY Net_migration DESC
LIMIT 10;

-- @block
-- Identification des pays ayant les taux de migration nette
-- les plus faibles afin d'étudier les tendances d'émigration.

SELECT Country,
       Region,
       Net_migration
FROM world_clean
WHERE Net_migration IS NOT NULL
ORDER BY Net_migration ASC
LIMIT 10;

-- @block
-- Calcul du taux d'accroissement naturel de la population
-- afin d'identifier les pays ayant la plus forte croissance démographique naturelle.

SELECT Country,
       Region,
       Birthrate,
       Deathrate,
       ROUND(Birthrate - Deathrate, 2) AS Natural_growth
FROM world_clean
WHERE Birthrate IS NOT NULL
      AND Deathrate IS NOT NULL
ORDER BY Natural_growth DESC
LIMIT 10;

-- @block
-- Identification des pays où le taux de mortalité
-- est supérieur au taux de natalité.

SELECT Country,
       Region,
       Birthrate,
       Deathrate,
       ROUND(Birthrate - Deathrate, 2) AS Natural_growth
FROM world_clean
WHERE Deathrate > Birthrate
ORDER BY Natural_growth ASC;

-- @block
-- Analyse de la relation entre le niveau d'alphabétisation
-- et la mortalité infantile.

SELECT CASE
           WHEN Literacy < 70 THEN 'Faible'
           WHEN Literacy < 90 THEN 'Moyen'
           ELSE 'Élevé'
       END AS Literacy_level,
       COUNT(*) AS Number_of_countries,
       ROUND(AVG(Infant_mortality), 2) AS Average_infant_mortality
FROM world_clean
WHERE Literacy IS NOT NULL
      AND Infant_mortality IS NOT NULL
GROUP BY Literacy_level
ORDER BY Average_infant_mortality DESC;

-- @block
-- Calcul de la proportion de terres cultivées par pays
-- en additionnant les terres arables et les cultures permanentes.

SELECT Country,
       Region,
       Arable,
       Crops,
       ROUND(Arable + Crops, 2) AS Cultivated_land
FROM world_clean
WHERE Arable IS NOT NULL
      AND Crops IS NOT NULL
ORDER BY Cultivated_land DESC
LIMIT 10;