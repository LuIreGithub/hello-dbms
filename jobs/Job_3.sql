-- @block
USE hello_dbms;

-- @block
CREATE TABLE students (
    student_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age INTEGER,
    grade VARCHAR(2)
);

-- @block
INSERT INTO students VALUES
(1, 'Alice', 'Johnson', 22, 'A+'),
(2, 'Bob', 'Smith', 20, 'B'),
(3, 'Charlie', 'Williams', 21, 'C'),
(4, 'David', 'Brown', 23, 'B+'),
(5, 'Eva', 'Davis', 19, 'A'),
(6, 'Frank', 'Jones', 22, 'C+');

-- @block
SELECT *
FROM students;

-- @block
SELECT *
FROM students
WHERE age > 20;

-- @block
SELECT *
FROM students
ORDER BY CASE grade
    WHEN 'A+' THEN 1
    WHEN 'A' THEN 2
    WHEN 'B+' THEN 3
    WHEN 'B' THEN 4
    WHEN 'C+' THEN 5
    WHEN 'C' THEN 6
END ASC;

-- @block
SELECT *
FROM students
ORDER BY CASE grade
    WHEN 'A+' THEN 1
    WHEN 'A' THEN 2
    WHEN 'B+' THEN 3
    WHEN 'B' THEN 4
    WHEN 'C+' THEN 5
    WHEN 'C' THEN 6
END DESC;
