-- @block
USE hello_dbms;

-- @block
SELECT Country
FROM world
WHERE Country LIKE 'B%';

-- @block
SELECT Country
FROM world
WHERE Country LIKE 'Al%';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '%y';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '%land';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '%w%';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '%oo%' 
OR Country LIKE '%ee%';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '%a%a%a%';

-- @block
SELECT Country
FROM world
WHERE Country LIKE '_r%';
