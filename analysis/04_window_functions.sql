-- W1: 7-day rolling average for India
SELECT date, new_cases,
       ROUND(AVG(new_cases) OVER (
           PARTITION BY location
           ORDER BY date
           ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
       ), 0) AS rolling_7day_avg
FROM covid_raw
WHERE location = 'India'
  AND new_cases IS NOT NULL
  AND new_cases > 0
ORDER BY date;

-- W2: Rank countries by deaths within each continent
SELECT continent, location, total_deaths, rank_in_continent
FROM (
    SELECT continent, location,
           MAX(total_deaths) AS total_deaths,
           RANK() OVER (
               PARTITION BY continent
               ORDER BY MAX(total_deaths) DESC
           ) AS rank_in_continent
    FROM covid_raw
    WHERE continent IS NOT NULL
      AND total_deaths IS NOT NULL
      AND iso_code NOT LIKE 'OWID_%'
      AND LENGTH(iso_code) = 3
    GROUP BY continent, location
)
WHERE rank_in_continent = 1
ORDER BY total_deaths DESC;

-- W3: Day over day growth % for India
SELECT date, new_cases,
       LAG(new_cases) OVER (PARTITION BY location ORDER BY date) AS prev_day_cases,
       ROUND(
           (new_cases - LAG(new_cases) OVER (PARTITION BY location ORDER BY date))
           / NULLIF(LAG(new_cases) OVER (PARTITION BY location ORDER BY date),0)*100
       ,2) AS day_growth_pct
FROM covid_raw
WHERE location = 'India'
  AND new_cases IS NOT NULL
  AND new_cases > 0
ORDER BY date;

-- W4: Cumulative cases over time
SELECT location, date, new_cases,
       SUM(new_cases) OVER (
           PARTITION BY location
           ORDER BY date
           ROWS UNBOUNDED PRECEDING
       ) AS cumulative_cases
FROM covid_raw
WHERE location IN ('India','United States','Brazil')
  AND new_cases IS NOT NULL
  AND new_cases > 0
ORDER BY location, date;

-- W5: Top 3 peak case days per country
SELECT * FROM (
    SELECT location, date, new_cases,
           ROW_NUMBER() OVER (
               PARTITION BY location
               ORDER BY new_cases DESC
           ) AS rn
    FROM covid_raw
    WHERE continent IS NOT NULL
      AND new_cases IS NOT NULL
      AND new_cases > 0
      AND iso_code NOT LIKE 'OWID_%'
      AND LENGTH(iso_code) = 3
)
WHERE rn <= 3
ORDER BY location, rn;