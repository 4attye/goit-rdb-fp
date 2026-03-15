-- Завдання 1

CREATE DATABASE pandemic;

USE pandemic;

SELECT * FROM infectious_cases;

-- Завдання 2

SELECT COUNT(*) FROM infectious_cases;


CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(100) NOT NULL,
    code VARCHAR(10) NOT NULL
);

INSERT INTO countries (entity, code)
SELECT DISTINCT Entity, Code
FROM infectious_cases;

SELECT * FROM countries;


CREATE TABLE cases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_id INT,
    year INT,
    number_yaws FLOAT,
    polio_cases FLOAT,
    cases_guinea_worm FLOAT,
    number_rabies FLOAT,
    number_malaria FLOAT,
    number_hiv FLOAT,
    number_tuberculosis FLOAT,
    number_smallpox FLOAT,
    number_cholera_cases FLOAT,
    FOREIGN KEY (country_id) REFERENCES countries(id)
);


INSERT INTO cases (
    country_id, year, number_yaws, polio_cases,
    cases_guinea_worm, number_rabies, number_malaria, number_hiv,
    number_tuberculosis, number_smallpox, number_cholera_cases
)
SELECT
    c.id,
    ic.Year,
    NULLIF(ic.Number_yaws, ''),
    NULLIF(ic.polio_cases, ''),
    NULLIF(ic.cases_guinea_worm, ''),
    NULLIF(ic.Number_rabies, ''),
    NULLIF(ic.Number_malaria, ''),
    NULLIF(ic.Number_hiv, ''),
    NULLIF(ic.Number_tuberculosis, ''),
    NULLIF(ic.Number_smallpox, ''),
    NULLIF(ic.Number_cholera_cases, '')
FROM infectious_cases ic
JOIN countries c
ON ic.Entity = c.entity AND ic.Code = c.code;

SELECT * FROM cases;


-- Завдання 3

SELECT 
    country_id,
    AVG(number_rabies) AS avg_rabies,
    MIN(number_rabies) AS min_rabies,
    MAX(number_rabies) AS max_rabies,
    SUM(number_rabies) AS sum_rabies
FROM cases 
WHERE number_rabies IS NOT NULL
GROUP BY country_id
ORDER BY avg_rabies DESC
LIMIT 10;


-- Завдання 4

SELECT
    year,
    MAKEDATE(year, 1) AS first_day_of_year,
    CURDATE() AS "current_date",
    TIMESTAMPDIFF(YEAR, MAKEDATE(year, 1), CURDATE()) AS year_difference
FROM cases;


-- Завдання 5

DELIMITER //

CREATE FUNCTION Year_diff(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
	DECLARE diff INT;
    SET diff = TIMESTAMPDIFF(YEAR, MAKEDATE(input_year, 1), CURDATE());
    RETURN diff;
END//

DELIMITER ;


SELECT
	year,
    MAKEDATE(year, 1) AS first_day_of_year,
	CURDATE() AS "current_date",
    Year_diff(year) AS year_difference
FROM cases
