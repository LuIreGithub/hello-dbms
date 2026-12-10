-- @block
USE hello_dbms;

-- @block
SELECT *
FROM nobel
WHERE yr = 1986;

-- @block
SELECT *
FROM nobel
WHERE yr = 1967
AND subject = 'Literature';

-- @block
SELECT yr, subject
FROM nobel
WHERE winner = 'Albert Einstein';

-- @block
SELECT yr, subject, winner
FROM nobel
WHERE subject = 'Literature'
AND yr BETWEEN 1980 AND 1989;

-- @block
SELECT *
FROM nobel
WHERE subject = 'Mathematics';

-- @block
SELECT COUNT(*)
FROM nobel
WHERE subject = 'Mathematics';
