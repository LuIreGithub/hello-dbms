-- @block
CREATE DATABASE IF NOT EXISTS SomeCompany;

-- @block
USE SomeCompany;

-- @block
-- Création sans clé étrangère pour éviter la dépendance circulaire.
CREATE TABLE IF NOT EXISTS Employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birthdate DATE,
    position VARCHAR(100),
    department_id INT
);

-- @block
CREATE TABLE IF NOT EXISTS Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    department_head INT,
    location VARCHAR(100),
    FOREIGN KEY (department_head) REFERENCES Employees(employee_id)
);

-- @block
-- À exécuter une seule fois après la création des deux tables.
ALTER TABLE Employees
ADD CONSTRAINT fk_employees_department
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- @block
INSERT INTO Departments
(department_id, department_name, department_head, location)
VALUES
(1, 'IT', NULL, 'Headquarters'),
(2, 'Project Management', NULL, 'Branch Office West'),
(3, 'Human Resources', NULL, 'Branch Office East');

-- @block
INSERT INTO Employees
(employee_id, first_name, last_name, birthdate, position, department_id)
VALUES
(1, 'John', 'Doe', '1990-05-15', 'Software Engineer', 1),
(2, 'Jane', 'Smith', '1985-08-20', 'Project Manager', 2),
(3, 'Mike', 'Johnson', '1992-03-10', 'Data Analyst', 1),
(4, 'Emily', 'Brown', '1988-12-03', 'UX Designer', 1),
(5, 'Alex', 'Williams', '1995-06-28', 'Software Developer', 1),
(6, 'Sarah', 'Miller', '1987-09-18', 'HR Specialist', 3),
(7, 'Ethan', 'Clark', '1991-02-14', 'Database Administrator', 1),
(8, 'Olivia', 'Garcia', '1984-07-22', 'Marketing Manager', 2),
(9, 'Emilia', 'Clark', '1986-01-12', 'HR Manager', 3),
(10, 'Daniel', 'Taylor', '1993-11-05', 'Systems Analyst', 1),
(11, 'William', 'Lee', '1994-08-15', 'Software Engineer', 1),
(12, 'Sophia', 'Baker', '1990-06-25', 'IT Manager', 2);

-- @block
UPDATE Departments
SET department_head = 11
WHERE department_id = 1;

-- @block
UPDATE Departments
SET department_head = 2
WHERE department_id = 2;

-- @block
UPDATE Departments
SET department_head = 6
WHERE department_id = 3;

-- @block
INSERT INTO Employees
(employee_id, first_name, last_name, birthdate, position, department_id)
VALUES
(13, 'Lucas', 'Martin', '1995-03-12', 'Data Scientist', 1),
(14, 'Emma', 'Wilson', '1993-07-21', 'Software Developer', 1),
(15, 'James', 'Thomas', '1991-04-08', 'Project Coordinator', 2),
(16, 'Charlotte', 'White', '1996-09-15', 'HR Assistant', 3),
(17, 'Noah', 'Harris', '1994-11-23', 'Data Engineer', 1),
(18, 'Amelia', 'Lewis', '1992-06-17', 'Business Analyst', 2),
(19, 'Oliver', 'Walker', '1997-02-10', 'Cybersecurity Analyst', 1),
(20, 'Isabella', 'Hall', '1990-08-25', 'Recruiter', 3);

-- @block
SELECT first_name, last_name, position
FROM Employees;

-- @block
UPDATE Employees
SET position = 'Data Scientist'
WHERE employee_id=3;

-- @block
SELECT first_name, last_name, department_name, location
FROM Employees JOIN Departments ON (Employees.department_id = Departments.department_id);

-- @block
SELECT first_name, last_name, department_name, location
FROM Employees JOIN Departments ON (Employees.department_id = Departments.department_id);

-- @block
SELECT first_name, last_name, department_name
FROM Employees
JOIN Departments ON (Employees.department_id = Departments.department_id)
WHERE department_name = 'IT';

-- @block
SELECT first_name, last_name, department_name
FROM Employees
JOIN Departments ON (Employees.department_id = Departments.department_id)
WHERE department_name = 'Project Management';

-- @block
SELECT first_name, last_name, department_name
FROM Employees
JOIN Departments ON (Employees.department_id = Departments.department_id)
WHERE department_name = 'Human Resources';

-- @block
SELECT department_name, first_name, last_name
FROM Departments
JOIN Employees ON department_head=employee_id
ORDER BY department_name ASC;

-- @block
INSERT INTO Departments
(department_id, department_name, department_head, location)
VALUES
(4, 'Marketing', 8, 'Headquarters');

-- @block
UPDATE Employees
SET department_id = 4
WHERE employee_id = 8;

-- @block
INSERT INTO Employees
(employee_id, first_name, last_name, birthdate, position, department_id)
VALUES
(21, 'Sofia', 'Anderson', '1988-06-12', 'Marketing Specialist', 4);

-- @block
SELECT first_name, last_name, department_name
FROM Employees
JOIN Departments ON (Employees.department_id = Departments.department_id)
WHERE department_name = 'Marketing';

-- @block
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- @block
INSERT INTO Projects
(project_id, project_name, start_date, end_date, department_id)
VALUES
(1, 'Database Migration', '2026-01-01', '2026-02-15', 1),
(2, 'Website Development', '2026-02-01', '2026-04-01', 1),
(3, 'Data Dashboard', '2026-03-01', '2026-03-25', 1),
(4, 'Security Upgrade', '2026-04-01', '2026-05-10', 1),
(5, 'Social Media Campaign', '2026-01-10', '2026-02-10', 4),
(6, 'Brand Strategy', '2026-02-15', '2026-03-15', 4),
(7, 'Product Launch', '2026-04-01', '2026-04-20', 4);

-- @block
SELECT department_name,
       COUNT(project_id) AS Total_projects,
       ROUND(AVG(DATEDIFF(end_date, start_date)), 2) AS Average_duration
FROM Projects
JOIN Departments ON (Projects.department_id = Departments.department_id)
WHERE department_name IN ('IT', 'Marketing')
GROUP BY department_name;

/*
Le département IT a réalisé plus de projets que
le département Marketing.

Cependant, la durée moyenne des projets est plus
courte dans le département Marketing.

Ces indicateurs ne suffisent pas à déterminer
quel département est le plus productif, car la
complexité des projets et les ressources humaines
peuvent être différentes.
*/