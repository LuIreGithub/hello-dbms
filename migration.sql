-- @block
USE hello_dbms;

-- @block
UPDATE eteam SET id = TRIM(id);

-- @block
UPDATE game SET team1 = TRIM(team1),
                team2 = TRIM(team2);

-- @block
UPDATE goal SET teamid = TRIM(teamid);

-- @block
ALTER TABLE eteam
MODIFY id VARCHAR(3) NOT NULL,
ADD PRIMARY KEY (id);

-- @block
ALTER TABLE game
MODIFY id INT NOT NULL,
MODIFY team1 VARCHAR(3),
MODIFY team2 VARCHAR(3),
ADD PRIMARY KEY (id),
ADD FOREIGN KEY (team1) REFERENCES eteam(id),
ADD FOREIGN KEY (team2) REFERENCES eteam(id);

-- @block
ALTER TABLE goal
MODIFY matchid INT NOT NULL,
MODIFY teamid VARCHAR(3),
MODIFY gtime INT NOT NULL,
ADD PRIMARY KEY (matchid, gtime),
ADD FOREIGN KEY (matchid) REFERENCES game(id),
ADD FOREIGN KEY (teamid) REFERENCES eteam(id);

-- @block
DESCRIBE eteam;

-- @block
DESCRIBE game;

-- @block
DESCRIBE goal;

-- @block
SHOW CREATE TABLE eteam;

-- @block
SHOW CREATE TABLE game;

-- @block
SHOW CREATE TABLE goal;

-- @block
SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'hello_dbms'
AND TABLE_NAME IN ('game', 'goal', 'eteam');