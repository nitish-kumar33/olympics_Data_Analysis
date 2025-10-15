drop table if exists olympics_Data_Analysis

CREATE TABLE olympics_Data_Analysis 
(   medal_id SERIAL PRIMARY KEY,
    city VARCHAR(100),
    year INT,
    sport VARCHAR(100),
    discipline VARCHAR(100),
    event VARCHAR(200),
    athlete VARCHAR(200),
    gender VARCHAR(10),
    country_code VARCHAR(10),
    country VARCHAR(100),
    event_gender VARCHAR(10),
    medal VARCHAR(20)
);
---------------------------------------------------------------------------------------------------
-- Load data from CSV file
COPY olympics_Data_Analysis(city, year, sport, discipline, event, athlete, gender, country_code, country, event_gender, medal)
FROM 'C:\Users\NITISH KUMAR\Downloads\Data Analyst & Data Science\data analyst\to do\Summer-Olympic-medals-1976-to-2008\1_B-Summer-Olympic-medals-1976-to-2008(Raw Data).csv'
with (format csv , DELIMITER ',' , HEADER true , ENCODING 'UTF8' , QUOTE '"' , ESCAPE '"');
-------------------------------------------------------------------------------------------------------------
select * from olympics_Data_Analysis ;
-----------------------------------------------------------------------------------------------
-- Check for data quality issues
SELECT 
    COUNT(*) as total_records,
    COUNT(DISTINCT year) as unique_years,
    COUNT(DISTINCT country) as unique_countries,
    COUNT(DISTINCT sport) as unique_sports,
    COUNT(DISTINCT athlete) as unique_athletes
FROM olympics_Data_Analysis;

-- Remove any potential duplicates
DELETE FROM olympics_Data_Analysis
WHERE medal_id IN (
    SELECT medal_id FROM (
        SELECT medal_id, 
               ROW_NUMBER() OVER (
                   PARTITION BY city, year, sport, discipline, event, athlete, gender, country_code , country, event_gender, medal 
                   ORDER BY medal_id
               ) as row_num
        FROM olympics_Data_Analysis
    ) t WHERE row_num > 1
);

-- Standardize data
UPDATE olympics_Data_Analysis
SET city = TRIM(city),
    sport = TRIM(sport),
	discipline = TRIM(discipline),
	event = TRIM(event),
	athlete = TRIM(athlete),
	country_code = TRIM(country_code),
	event_gender = TRIM(event_gender),
    medal = UPPER(TRIM(medal)),
    gender = UPPER(TRIM(gender)),
    country = TRIM(country);
-------------------------------------------------------------------------------------------------------------------------------
-- Top 20 countries by total medal count
SELECT 
    country,
    COUNT(*) as total_medals,
    SUM(CASE WHEN medal = 'GOLD' THEN 1 ELSE 0 END) as gold_medals,
    SUM(CASE WHEN medal = 'SILVER' THEN 1 ELSE 0 END) as silver_medals,
    SUM(CASE WHEN medal = 'BRONZE' THEN 1 ELSE 0 END) as bronze_medals
FROM olympics_Data_Analysis
GROUP BY country
ORDER BY total_medals DESC
LIMIT 20;
--------------------------------------------------------------------------------

-- Medal distribution by year
SELECT 
    year,
    COUNT(*) as total_medals,
    COUNT(DISTINCT country) as participating_countries,
    COUNT(DISTINCT sport) as number_of_sports
FROM olympics_Data_Analysis
GROUP BY year
ORDER BY year;
---------------------------------------------------------------------
-- Athletes with most medals
SELECT 
    athlete,
    country,
    COUNT(*) as total_medals,
    COUNT(DISTINCT sport) as sports_participated,
    MIN(year) as first_olympics,
    MAX(year) as last_olympics
FROM olympics_Data_Analysis
GROUP BY athlete, country
HAVING COUNT(*) >= 5
ORDER BY total_medals DESC;
------------------------------------------------------------------
-- Gender distribution by sport
SELECT 
    sport,
    COUNT(CASE WHEN gender = 'MEN' THEN 1 END) as male_medals,
    COUNT(CASE WHEN gender = 'WOMEN' THEN 1 END) as female_medals,
    ROUND(
        COUNT(CASE WHEN gender = 'WOMEN' THEN 1 END) * 100.0 / COUNT(*), 2
    ) as female_percentage
FROM olympics_Data_Analysis
GROUP BY sport
ORDER BY female_percentage DESC;
---------------------------------------------------------------------------------
-- Top 5 countries medal count by Olympics year
WITH country_year_medals AS (
    SELECT 
        country, 
        year, 
        COUNT(*) as medals,
        RANK() OVER (PARTITION BY year ORDER BY COUNT(*) DESC) as rank
    FROM olympics_Data_Analysis
    GROUP BY country, year
)
SELECT 
    year,
    country,
    medals,
    rank
FROM country_year_medals
WHERE rank <= 5
ORDER BY year, rank;
---------------------------------------------------------------------------------
-- Medal distribution by host city
SELECT 
    city,
    year,
    COUNT(*) as total_medals_awarded,
    COUNT(DISTINCT country) as countries_with_medals,
    COUNT(DISTINCT sport) as sports_with_medals
FROM olympics_Data_Analysis
GROUP BY city, year
ORDER BY total_medals_awarded DESC;
--------------------------------------------------------------------------------------
select * from olympics_Data_Analysis ;
