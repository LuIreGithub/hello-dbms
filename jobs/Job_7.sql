-- @block
USE hello_dbms;

-- @block
/*
1. Analyse des cardinalités
Relation entre game et goal 1..1 - 0..*
Un match peut comporter zéro, un ou plusiers buts.
Chaque but appartient à un seul match.

Relation entre goal et eteam 0..* - 1..1
Un équipe peut marquer zéro, un ou plusiers buts.
Chaque but est attribué à un seul équipe.

Relation entre eteam et game 1..1 - 0..*
Un match oppose exactement deux équipes.
Une équipe peut participer à zéro, un ou plusieurs matchs.
Dans le modèle relationnel, les deux équipes sont
représentées séparément par team1 et team2,
chacun ayant une cardinalité de 1..1
du côté de la table eteam.
*/




SELECT matchid, player
FROM goal WHERE teamid='GER';

-- @block
SELECT id, stadium, team1, team2
FROM game WHERE id=1012;

-- @block
SELECT player, teamid, stadium, mdate 
FROM game JOIN goal ON (id=matchid)
WHERE teamid='GER';

-- @block
SELECT team1, team2, player
FROM game JOIN goal ON (id=matchid)
WHERE player LIKE '%Mario%';

-- @block
SELECT * 
FROM goal JOIN eteam ON (id=teamid);

-- @block
SELECT player, teamid, coach, gtime 
FROM goal JOIN eteam ON (id=teamid)
WHERE gtime <= 10;

-- @block
SELECT mdate, teamname
FROM game JOIN eteam ON (team1=eteam.id)
WHERE coach='Fernando Santos';

-- @block
SELECT player
FROM game JOIN goal ON (id=matchid)
WHERE stadium= 'National Stadium, Warsaw';

-- @block
SELECT teamid, COUNT(*) AS Total_goals
FROM goal
GROUP BY teamid;

-- @block
SELECT stadium, COUNT(*) AS Total_goals
FROM game JOIN goal ON (id=matchid)
GROUP BY stadium;

-- @block
SELECT game.id, mdate, COUNT(*) AS Total_goals
FROM game
JOIN goal ON game.id = goal.matchid
WHERE teamid = 'FRA'
GROUP BY game.id, mdate;
