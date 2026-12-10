-- @block
-- Création de la base de données dédiée
-- au calcul de l'empreinte carbone.

CREATE DATABASE IF NOT EXISTS CarbonFootprint;

-- @block
-- Sélection de la base de données.

USE CarbonFootprint;

-- @block
SHOW TABLES;

-- @block
-- Création de la table Country contenant la répartition
-- des sources de production d'électricité par pays.

CREATE TABLE Country (
    Country VARCHAR(100) PRIMARY KEY,
    Coal DECIMAL(5,2),
    Gas DECIMAL(5,2),
    Oil DECIMAL(5,2),
    Hydro DECIMAL(5,2),
    Renewable DECIMAL(5,2),
    Nuclear DECIMAL(5,2)
);

-- @block
-- Création de la table World contenant la répartition
-- des sources de production d'électricité par région du monde.

CREATE TABLE World (
    Region VARCHAR(100) PRIMARY KEY,
    Coal DECIMAL(5,2),
    Gas DECIMAL(5,2),
    Oil DECIMAL(5,2),
    Hydro DECIMAL(5,2),
    Renewable DECIMAL(5,2),
    Nuclear DECIMAL(5,2)
);

-- @block
USE CarbonFootprint;

-- @block
-- Vérification du nombre de lignes importées dans chaque table.

SELECT 'Country' AS Table_name, COUNT(*) AS Total_rows
FROM Country
UNION ALL
SELECT 'World', COUNT(*)
FROM World;

-- @block
-- Aperçu des données par pays.

SELECT *
FROM Country
LIMIT 10;

-- @block
-- Aperçu des données par région du monde.

SELECT *
FROM World;

-- @block
-- Analyse de la répartition mondiale des sources
-- de production d'électricité en 2015.

SELECT *
FROM World
WHERE Region = 'World';

-- @block
-- Comparaison de la dépendance aux énergies fossiles
-- dans les différentes régions du monde.

SELECT Region,
       Coal,
       Gas,
       Oil,
       ROUND(Coal + Gas + Oil, 2) AS `Fossil_energy (%)`
FROM World
WHERE Region <> 'World'
ORDER BY `Fossil_energy (%)` DESC;

-- @block
-- Identification des dix pays les plus dépendants
-- des énergies fossiles pour la production d'électricité.

SELECT Country,
       Coal,
       Gas,
       Oil,
       ROUND(Coal + Gas + Oil, 2) AS `Fossil_energy (%)`
FROM Country
ORDER BY `Fossil_energy (%)` DESC
LIMIT 10;

-- Observation :
-- En 2015, les énergies fossiles représentent 66,4 % de la
-- production mondiale d'électricité. Le charbon est la
-- source principale avec une part de 40,7 %.

-- Observation :
-- Le Moyen-Orient et l'Afrique du Nord présentent la plus
-- forte dépendance aux énergies fossiles (96,3 %),
-- contrairement à l'Amérique latine et aux Caraïbes (43,1 %).
-- L'écart entre ces deux régions est de 53,2 points de pourcentage.

-- Observation :
-- Certains pays dépendent entièrement des énergies fossiles.
-- Cependant, leur mix électrique est différent.
-- Le Botswana utilise principalement du charbon, tandis
-- que le Qatar et le Turkménistan utilisent uniquement du gaz.
-- Une même dépendance aux énergies fossiles n'implique donc
-- pas nécessairement la même intensité carbone.

-- @block
-- Création d'une vue permettant de calculer la contribution
-- de chaque source d'énergie à l'intensité carbone
-- de la production d'électricité par pays.

CREATE OR REPLACE VIEW Country_emissions AS
SELECT Country,
       Coal / 100 * 820 AS Coal_emissions,
       Gas / 100 * 490 AS Gas_emissions,
       Oil / 100 * 740 AS Oil_emissions,
       Hydro / 100 * 24 AS Hydro_emissions,
       Renewable / 100 * 41 AS Renewable_emissions,
       Nuclear / 100 * 12 AS Nuclear_emissions
FROM Country;

-- @block
-- Calcul de l'intensité carbone totale par pays
-- exprimée en gCO2/kWh.

SELECT Country,
       ROUND(
           Coal_emissions +
           Gas_emissions +
           Oil_emissions +
           Hydro_emissions +
           Renewable_emissions +
           Nuclear_emissions, 2
       ) AS Total_emissions
FROM Country_emissions
ORDER BY Total_emissions DESC;

-- @block
-- Calcul du pourcentage de contribution de chaque source
-- d'énergie aux émissions totales de CO2 par pays.

WITH emissions AS (
    SELECT *,
           Coal_emissions +
           Gas_emissions +
           Oil_emissions +
           Hydro_emissions +
           Renewable_emissions +
           Nuclear_emissions AS Total_emissions
    FROM Country_emissions
)

SELECT Country,
       ROUND(Coal_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Coal (%)`,
       ROUND(Gas_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Gas (%)`,
       ROUND(Oil_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Oil (%)`,
       ROUND(Hydro_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Hydro (%)`,
       ROUND(Renewable_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Renewable (%)`,
       ROUND(Nuclear_emissions / NULLIF(Total_emissions, 0) * 100, 2) AS `Nuclear (%)`
FROM emissions
ORDER BY Country;

