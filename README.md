# COVID-19 Data Pipeline — Snowflake SQL Analysis

## Overview
End-to-end data pipeline that loads 400,000+ rows of real 
COVID-19 data into Snowflake and analyses global trends 
using advanced SQL including window functions.

## Tech Stack
- Snowflake (free trial)
- SQL (window functions, CTEs, aggregations)
- GitHub

## Dataset
Our World in Data (OWID)
Source: https://github.com/owid/covid-19-data

## Project Structure
- setup/ → database, schema, warehouse creation
- load/  → table creation and CSV loading via stage
- analysis/ → basic queries and window functions

## Key Findings
1. USA had the highest total cases globally
2. Yemen had the highest death rate (~18-19%)
3. Gibraltar had the highest vaccination rate
4. January 2022 was worst month globally (Omicron wave)
5. India peak day → 2021-05-09 (Delta wave, 400k+ cases)
6. South Africa, India, USA, Brazil, Russia, Australia
   were worst hit in their respective continents

## Concepts Practiced
- Snowflake stages and COPY INTO
- Data quality handling (NULLs, zeros, territories)
- GROUP BY, HAVING, DATE_TRUNC
- Window functions: RANK, ROW_NUMBER, LAG, 
  rolling averages, cumulative SUM