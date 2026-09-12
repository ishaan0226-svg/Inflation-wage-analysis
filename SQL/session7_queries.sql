
-- CREATE DATABASE inflation_wage_project;

-- USE inflation_wage_project;


-- CREATE TABLE inflation_wage_data (
--     Date DATE,
--     CPI DECIMAL(10,3),
--     Average_Hourly_Earnings DECIMAL(10,2),
--     Unemployment_Rate DECIMAL(5,2),
--     Federal_Funds_Rate DECIMAL(5,2),
--     Year INT,
--     Month INT,
--     Inflation_Rate DECIMAL(10,4),
--     Wage_Growth_Rate DECIMAL(10,4),
--     Wage_Inflation_Gap DECIMAL(10,4),
--     Real_Wage_Index DECIMAL(10,4)
-- );


SELECT COUNT(*) AS total_records
FROM inflation_wage_data;

SELECT 
    MIN(Date) AS start_date,
    MAX(Date) AS end_date
FROM inflation_wage_data;

-- Average inflation, wage growth, and wage-inflation gap
SELECT 
    ROUND(AVG(Inflation_Rate), 2) AS avg_inflation_rate,
    ROUND(AVG(Wage_Growth_Rate), 2) AS avg_wage_growth_rate,
    ROUND(AVG(Wage_Inflation_Gap), 2) AS avg_wage_inflation_gap
FROM inflation_wage_data;

-- Highest inflation years
SELECT 
    Year,
    ROUND(AVG(Inflation_Rate), 2) AS avg_inflation_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_inflation_rate DESC
LIMIT 10;

-- Lowest inflation years
SELECT 
    Year,
    ROUND(AVG(Inflation_Rate), 2) AS avg_inflation_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_inflation_rate ASC
LIMIT 10;


-- Highest wage growth years
SELECT 
    Year,
    ROUND(AVG(Wage_Growth_Rate), 2) AS avg_wage_growth_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_wage_growth_rate DESC
LIMIT 10;

-- Lowest wage growth years
SELECT 
    Year,
    ROUND(AVG(Wage_Growth_Rate), 2) AS avg_wage_growth_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_wage_growth_rate ASC
LIMIT 10;

-- Years where inflation outpaced wage growth
SELECT 
    Year,
    ROUND(AVG(Inflation_Rate), 2) AS avg_inflation_rate,
    ROUND(AVG(Wage_Growth_Rate), 2) AS avg_wage_growth_rate,
    ROUND(AVG(Wage_Inflation_Gap), 2) AS avg_wage_inflation_gap
FROM inflation_wage_data
GROUP BY Year
HAVING avg_wage_inflation_gap < 0
ORDER BY avg_wage_inflation_gap ASC;

-- Years where wages outpaced inflation
SELECT 
    Year,
    ROUND(AVG(Inflation_Rate), 2) AS avg_inflation_rate,
    ROUND(AVG(Wage_Growth_Rate), 2) AS avg_wage_growth_rate,
    ROUND(AVG(Wage_Inflation_Gap), 2) AS avg_wage_inflation_gap
FROM inflation_wage_data
GROUP BY Year
HAVING avg_wage_inflation_gap > 0
ORDER BY avg_wage_inflation_gap DESC;

-- Worst purchasing power years
SELECT 
    Year,
    ROUND(AVG(Wage_Inflation_Gap), 2) AS avg_wage_inflation_gap
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_wage_inflation_gap ASC
LIMIT 10;

-- Best purchasing power years
SELECT 
    Year,
    ROUND(AVG(Wage_Inflation_Gap), 2) AS avg_wage_inflation_gap
FROM inflation_wage_data
GROUP BY Year
ORDER BY avg_wage_inflation_gap DESC
LIMIT 10;

-- Real wage index by year
SELECT 
    Year,
    ROUND(AVG(Real_Wage_Index), 2) AS avg_real_wage_index
FROM inflation_wage_data
GROUP BY Year
ORDER BY Year;

-- Average unemployment by year
SELECT 
    Year,
    ROUND(AVG(Unemployment_Rate), 2) AS avg_unemployment_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY Year;

-- Average federal funds rate by year
SELECT 
    Year,
    ROUND(AVG(Federal_Funds_Rate), 2) AS avg_federal_funds_rate
FROM inflation_wage_data
GROUP BY Year
ORDER BY Year;

-- Highest inflation months
SELECT 
    Date,
    ROUND(Inflation_Rate, 2) AS inflation_rate,
    ROUND(Wage_Growth_Rate, 2) AS wage_growth_rate,
    ROUND(Wage_Inflation_Gap, 2) AS wage_inflation_gap
FROM inflation_wage_data
WHERE Inflation_Rate > 5
ORDER BY Inflation_Rate DESC;

-- Months where inflation was higher than wage growth
SELECT 
    Date,
    ROUND(Inflation_Rate, 2) AS inflation_rate,
    ROUND(Wage_Growth_Rate, 2) AS wage_growth_rate,
    ROUND(Wage_Inflation_Gap, 2) AS wage_inflation_gap
FROM inflation_wage_data
WHERE Wage_Inflation_Gap < 0
ORDER BY Wage_Inflation_Gap ASC;

