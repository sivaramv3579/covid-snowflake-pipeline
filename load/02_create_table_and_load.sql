-- Step 1: Create Table
CREATE OR REPLACE TABLE covid_raw (
  iso_code            VARCHAR,
  continent           VARCHAR,
  location            VARCHAR,
  date                DATE,
  total_cases         FLOAT,
  new_cases           FLOAT,
  total_deaths        FLOAT,
  new_deaths          FLOAT,
  total_vaccinations  FLOAT,
  people_vaccinated   FLOAT,
  population          FLOAT,
  gdp_per_capita      FLOAT
);

-- Step 2: Create File Format
CREATE OR REPLACE FILE FORMAT covid_csv_format
  TYPE = 'CSV'
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  SKIP_HEADER = 1
  NULL_IF = ('', 'NA');

-- Step 3: Create Stage
CREATE OR REPLACE STAGE covid_stage
  FILE_FORMAT = covid_csv_format;

-- Step 4: Load Data
COPY INTO covid_raw (
  iso_code, continent, location, date,
  total_cases, new_cases, total_deaths, new_deaths,
  total_vaccinations, people_vaccinated, population, gdp_per_capita
)
FROM (
  SELECT $1,$2,$3,$4,$5,$6,$8,$9,$35,$36,$63,$53
  FROM @covid_stage
)
FILE_FORMAT = covid_csv_format
ON_ERROR = 'CONTINUE';

-- Step 5: Verify
SELECT COUNT(*) FROM covid_raw;
SELECT * FROM covid_raw LIMIT 10;