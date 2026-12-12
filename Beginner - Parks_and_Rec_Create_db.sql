DROP DATABASE IF EXISTS `Parks_and_Recreation`;
CREATE DATABASE `Parks_and_Recreation`;
USE `Parks_and_Recreation`;


CREATE TABLE employee_demographics (
  employee_id INT NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  birth_date DATE,
  PRIMARY KEY (employee_id)
);

CREATE TABLE employee_salary (
  employee_id INT NOT NULL,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  occupation VARCHAR(50),
  salary INT,
  dept_id INT
);


INSERT INTO employee_demographics (employee_id, first_name, last_name, age, gender, birth_date)
VALUES
(1,'Leslie', 'Knope', 44, 'Female','1979-09-25'),
(3,'Tom', 'Haverford', 36, 'Male', '1987-03-04'),
(4, 'April', 'Ludgate', 29, 'Female', '1994-03-27'),
(5, 'Jerry', 'Gergich', 61, 'Male', '1962-08-28'),
(6, 'Donna', 'Meagle', 46, 'Female', '1977-07-30'),
(7, 'Ann', 'Perkins', 35, 'Female', '1988-12-01'),
(8, 'Chris', 'Traeger', 43, 'Male', '1980-11-11'),
(9, 'Ben', 'Wyatt', 38, 'Male', '1985-07-26'),
(10, 'Andy', 'Dwyer', 34, 'Male', '1989-03-25'),
(11, 'Mark', 'Brendanawicz', 40, 'Male', '1983-06-14'),
(12, 'Craig', 'Middlebrooks', 37, 'Male', '1986-07-27');


INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES
(1, 'Leslie', 'Knope', 'Deputy Director of Parks and Recreation', 75000,1),
(2, 'Ron', 'Swanson', 'Director of Parks and Recreation', 70000,1),
(3, 'Tom', 'Haverford', 'Entrepreneur', 50000,1),
(4, 'April', 'Ludgate', 'Assistant to the Director of Parks and Recreation', 25000,1),
(5, 'Jerry', 'Gergich', 'Office Manager', 50000,1),
(6, 'Donna', 'Meagle', 'Office Manager', 60000,1),
(7, 'Ann', 'Perkins', 'Nurse', 55000,4),
(8, 'Chris', 'Traeger', 'City Manager', 90000,3),
(9, 'Ben', 'Wyatt', 'State Auditor', 70000,6),
(10, 'Andy', 'Dwyer', 'Shoe Shiner and Musician', 20000, NULL),
(11, 'Mark', 'Brendanawicz', 'City Planner', 57000, 3),
(12, 'Craig', 'Middlebrooks', 'Parks Director', 65000,1);



CREATE TABLE parks_departments (
  department_id INT NOT NULL AUTO_INCREMENT,
  department_name varchar(50) NOT NULL,
  PRIMARY KEY (department_id)
);

INSERT INTO parks_departments (department_name)
VALUES
('Parks and Recreation'),
('Animal Control'),
('Public Works'),
('Healthcare'),
('Library'),
('Finance');

SELECT first_name, last_name, age
FROM employee_demographics
;

SELECT age, (age + 10) * 10 AS calculated_age
FROM employee_demographics;

#single line comment

SELECT DISTINCT gender
from employee_demographics;

SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM employee_demographics
WHERE birth_date > 1990-01-01;

SELECT *
FROM employee_demographics
WHERE (first_name = 'TOM' AND age = '44') OR age = 40;

-- Finds names starting with 'a', having at least 3 characters following 'a'

SELECT first_name
FROM employee_demographics
WHERE first_name LIKE 'a___%';

###########################################################################
SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender;
###########################################################################

SELECT gender, age
FROM employee_demographics
ORDER BY gender ASC, age ASC;

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%' -- Row-level filter
GROUP BY occupation
HAVING AVG(salary) > 75000;      -- Aggregate filter

-- Retrieves top 4th oldest employees
SELECT *
FROM employee_demographics
ORDER BY age DESC
;

SELECT gender, AVG(age) AS average_age
FROM employee_demographics
GROUP BY gender
HAVING average_age > 40;

SELECT dem.employee_id, dem.first_name, occupation, salary
FROM employee_demographics as dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;

-- LEFT JOIN Example
SELECT dem. employee_id, dem.first_name, sal.salary
FROM employee_demographics as dem
LEFT JOIN employee_salary as sal
	 ON dem.employee_id = sal.employee_id;
     
-- RIGHT JOIN Example
SELECT sal.employee_id, sal.occupation, dem.first_name
FROM employee_demographics as dem
RIGHT JOIN employee_salary as sal
	ON dem.employee_id = sal.employee_id;
 
-- Linking employee demographics, salary, and parks department reference tables
SELECT
    dem.employee_id,
    dem.first_name,
    sal.occupation,
    pd.department_name
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
    ON sal.dept_id = pd.department_id;

-- Default union (remove duplicates)

SELECT first_name, last_name
FROM employee_demographics
UNION
SELECT first_name, last_name
FROM employee_salary;

SELECT first_name, last_name
FROM employee_demographics
UNION ALL
SELECT first_name, last_name
FROM employee_salary;

SELECT first_name, last_name, 'old man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = "Male"
UNION
SELECT first_name, last_name, 'old lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = "Lady"
UNION
SELECT first_name, last_name, 'Highly Paid Employee'
FROM employee_salary
WHERE SALARY >70000;

SELECT first_name, last_name, upper(first_name), lower(last_name), length(first_name)
FROM employee_demographics
ORDER BY length(first_name);

SELECT TRIM(first_name) AS simply, RTRIM(first_name) AS rightly, LTRIM(first_name) AS leftly, LEFT(first_name, 3), RIGHT(first_name, 3), 
birth_date, SUBSTRING(birth_date, 6, 2) AS birth_month
FROM employee_demographics;

SELECT *
FROM employee_demographics;

SELECT REPLACE(birth_date ,'-','/'), LOCATE('a', first_name), CONCAT(first_name,"  ",last_name) AS full_name
FROM employee_demographics;

SELECT first_name, last_name, age,
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'Old'
    WHEN age >= 50 THEN 'Bhag bhosdike'
END AS age_bracket
FROM employee_demographics;

SELECT first_name, last_name, salary,
CASE
WHEN SALARY < 50000 THEN salary*1.5
WHEN SALARY > 50000 THEN salary*1.7
END AS new_salary,
CASE
WHEN dept_id = 6 THEN salary*1.10
END AS bonus
FROM employee_salary;

-- Employees in the Parks and Recreation department (dept_id = 1)

SELECT *
FROM employee_demographics
WHERE employee_id IN (
SELECT employee_id
FROM employee_salary
WHERE dept_id = 1);

SELECT *
FROM employee_salary;

SELECT first_name, salary,
	(SELECT avg(salary)
    FROM employee_salary) AS avg_salary
FROM employee_salary;


SELECT AVG(max_age) AS avg_max_age
FROM (
    SELECT 
        gender, 
        AVG(age) AS avg_age, 
        MAX(age) AS max_age, 
        MIN(age) AS min_age, 
        COUNT(age) AS count_age
    FROM employee_demographics
    GROUP BY gender
) AS agg_table;

SELECT 
dem.first_name,
dem.last_name,
dem.gender,
sal.salary,
SUM(sal.salary)
OVER(PARTITION BY dem.gender ORDER BY dem.employee_id) AS rolling_total
FROM employee_demographics AS dem
JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id;

SELECT
dem.employee_id,
dem.first_name,
dem.last_name,
dem.gender,
sal.salary,
ROW_NUMBER() OVER (PARTITION BY dem.gender ORDER BY sal.salary DESC) AS row_num,
RANK() OVER(PARTITION BY dem.gender ORDER BY sal.salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY dem.gender ORDER BY sal.salary DESC) as dense_rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	on dem.employee_id = sal.employee_id;

WITH CTE_Example (Gender, Avg_Sal, Max_Sal, Min_Sal, Count_Sal) AS (
SELECT
dem. gender,
AVG(sal.salary),
MAX(sal.salary),
MIN(sal.salary),
COUNT(sal.salary)
FROM employee_demographics AS dem
JOIN employee_salary AS sal
ON dem.employee_id = sal.employee_id
GROUP BY dem.gender
)
SELECT AVG(Avg_Sal) AS overall_avg_of_gender_avgs
FROM CTE_Example;

WITH CTE_EXAMPLE AS (
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_EXAMPLE2 AS (
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_EXAMPLE AS CTE1
JOIN CTE_EXAMPLE2 AS CTE2
	ON CTE1.employee_id = CTE2.employee_id;
    
CREATE TEMPORARY TABLE temp_table(
first_name VARCHAR(50),
last_name VARCHAR(50),
favorite_movie VARCHAR(100)
);

INSERT INTO temp_table
VALUES ('Alex', 'Freberg', 'Lord of the Rings: The Two Towers');

SELECT * FROM temp_table;

CREATE TEMPORARY TABLE salaary_over_50k
SELECT *
FROM employee_salary
WHERE salary >=50000;

SELECT *
FROM salaary_over_50k;

DELIMITER $$
CREATE PROCEDURE large_salaries4(p_employee_id INT)
BEGIN
	SELECT salary
    FROM employee_salary
    WHERE employee_id = p_employee_id;
END$$
DELIMITER ;

CALL large_salaries4(1);

USE parks_and_recreation;
DROP PROCEDURE IF EXISTS large_salaries10;

DELIMITER $$
CREATE PROCEDURE large_salaries10()
BEGIN
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM employee_salary
WHERE salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries10();

DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;

### TEST the tigger by inserting into employee_salary;
INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id) 
VALUES (14, 'Mean-Talphio', 'Caperstein', 'Entertainment 100p CEO', 1000000, NULL);

SELECT *
FROM employee_demographics;

### EVENTS
DELIMITER $$
CREATE EVENT delete_retiriees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
    FROM employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ;

SHOW VARIABLES LIKE 'event%';

SHOW EVENTS;

#stop the event
ALTER EVENT delete_retirees DISABLE;

SHOW EVENTS;
SELECT DATABASE();
ALTER EVENT parks_and_recreation.delete_retirees DISABLE;

#Part 1: Beginner Fundamentals

SELECT first_name, birth_date
FROM employee_demographics
WHERE birth_date > '1980-01-01' and first_name LIKE 'a___%';

SELECT *
FROM employee_demographics
WHERE (gender = 'female' AND age < 35) OR age > 50;

SELECT occupation, COUNT(occupation), AVG(salary) AS avg_salary
FROM employee_salary
WHERE occupation != 'Entrepreneur'
GROUP BY OCCUPATION
HAVING AVG(salary) > 50000
ORDER BY avg_salary DESC;

SELECT first_name, salary
FROM employee_salary
ORDER BY salary DESC
LIMIT 2,1;

SELECT dem.employee_id, sal.first_name, sal.last_name
FROM employee_demographics as dem
RIGHT JOIN employee_salary as sal
	on dem.employee_id = sal.employee_id
WHERE dem.employee_id IS NULL;

SELECT 	dem.first_name, 
		dem.last_name,
        dem.age,
        sal.occupation,
        sal.salary,
        pd.department_name
FROM employee_demographics as dem
INNER JOIN employee_salary as sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments as pd
	ON sal.dept_id= pd.department_id;

SELECT emp1.employee_id as emp1_id,
	   emp1.first_name as emp1_name,
       emp2.employee_id as emp2_id,
       emp2.first_name as emp2_name
FROM employee_salary as emp1
JOIN employee_salary as emp2
ON emp1.employee_id + 2 = emp2.employee_id;

SELECT first_name, last_name, 'Under 35' as category
FROM employee_demographics
WHERE age < 35
UNION
SELECT first_name, last_name, 'HIGH Earner' AS Category
FROM employee_salary
WHERE salary >= 70000
ORDER BY first_name;








    




















