-- Q1: Top 20 countries by total cases
SELECT location,
       MAX(total_cases)  AS total_cases,
       MAX(total_deaths) AS total_deaths,
       ROUND(MAX(total_deaths)/NULLIF(MAX(total_cases),0)*100,2) AS death_rate_pct
FROM covid_raw
WHERE continent IS NOT NULL
  AND total_cases IS NOT NULL
  AND iso_code NOT LIKE 'OWID_%'
  AND LENGTH(iso_code) = 3
GROUP BY location
ORDER BY total_cases DESC
LIMIT 20;

-- Q2: Daily new cases for India
SELECT date, new_cases
FROM covid_raw
WHERE location = 'India'
  AND new_cases IS NOT NULL
  AND new_cases > 0
ORDER BY date;

-- Q3: Death rate by country
SELECT location,
       MAX(total_cases)  AS total_cases,
       MAX(total_deaths) AS total_deaths,
       ROUND(MAX(total_deaths)/NULLIF(MAX(total_cases),0)*100,2) AS death_rate_pct
FROM covid_raw
WHERE continent IS NOT NULL
  AND total_cases IS NOT NULL
  AND iso_code NOT LIKE 'OWID_%'
  AND LENGTH(iso_code) = 3
GROUP BY location
ORDER BY death_rate_pct DESC
LIMIT 20;

-- Q4: Vaccination rate by country
SELECT location,
       MAX(people_vaccinated) AS total_vaccinated,
       MAX(population)        AS population,
       ROUND(MAX(people_vaccinated)/NULLIF(MAX(population),0)*100,2) AS vaccinated_pct
FROM covid_raw
WHERE continent IS NOT NULL
  AND iso_code NOT LIKE 'OWID_%'
  AND LENGTH(iso_code) = 3
  AND people_vaccinated IS NOT NULL
GROUP BY location
ORDER BY vaccinated_pct DESC
LIMIT 15;

-- Q5: Monthly global case trend
SELECT DATE_TRUNC('month', date) AS month,
       SUM(new_cases)            AS monthly_cases
FROM covid_raw
WHERE location = 'World'
  AND new_cases IS NOT NULL
  AND new_cases > 0
GROUP BY 1
ORDER BY 1;