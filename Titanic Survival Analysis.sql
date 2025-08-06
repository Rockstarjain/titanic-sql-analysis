CREATE DATABASE titanic_db;
USE titanic_db;
CREATE TABLE titanic_cleaned (
    PassengerId INT PRIMARY KEY,
    Survived TINYINT,
    Pclass TINYINT,
    Sex VARCHAR(10),
    Age FLOAT,
    SibSp INT,
    Parch INT,
    Fare FLOAT,
    Embarked VARCHAR(5)
);

SELECT 
    *
FROM
    titanic_cleaned
LIMIT 20;
SELECT 
    COUNT(*) AS TOTAL_PASSENGER
FROM
    titanic_cleaned;

SELECT 
    COUNT(*) AS TOTAL_PASSENGER,
    SUM(survived) AS total_survived,
    ROUND(AVG(survived) * 100, 2) AS survival_Rate
FROM
    titanic_cleaned;

SELECT 
    sex,
    COUNT(*) AS total_passenger,
    SUM(survived) AS survived,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM
    titanic_cleaned
GROUP BY sex;

SELECT 
    Pclass,
    COUNT(*) AS total,
    SUM(Survived) AS survived,
    ROUND(AVG(Survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY Pclass
ORDER BY Pclass;	

SELECT 
    CASE 
        WHEN Age < 10 THEN '0-9'
        WHEN Age BETWEEN 10 AND 19 THEN '10-19'
        WHEN Age BETWEEN 20 AND 29 THEN '20-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total,
    SUM(Survived) AS survived,
    ROUND(AVG(Survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY age_group
ORDER BY age_group;

SELECT 
    Embarked,
    COUNT(*) AS total,
    SUM(Survived) AS survived,
    ROUND(AVG(Survived) * 100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY Embarked
order by survival_rate desc;

SELECT
    SibSp,
    COUNT(*) AS total,
    SUM(Survived) AS survived,
    ROUND(AVG(Survived)*100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY SibSp
ORDER BY survival_rate desc;

SELECT
    CASE 
        WHEN Fare >= (SELECT AVG(Fare) FROM titanic_cleaned) THEN 'Above Average Fare'
        ELSE 'Below Average Fare'
    END AS fare_group,
    COUNT(*) AS total,
    SUM(Survived) AS survived,
    ROUND(AVG(Survived)*100, 2) AS survival_rate
FROM titanic_cleaned
GROUP BY fare_group;

SELECT
    PassengerId,
    Pclass,
    Fare,
    Survived,
    RANK() OVER (PARTITION BY Pclass ORDER BY Fare DESC) AS fare_rank_in_class
FROM titanic_cleaned;

WITH age_stats AS (
    SELECT
        Survived,
        ROUND(AVG(Age), 2) AS avg_age,
        COUNT(*) AS count_passengers
    FROM titanic_cleaned
    WHERE Age IS NOT NULL
    GROUP BY Survived
)
SELECT 
    CASE WHEN Survived = 1 THEN 'Survived' ELSE 'Did Not Survive' END AS outcome,
    avg_age,
    count_passengers
FROM age_stats;







	



























