-- Step 1: Database and Schema Setup
CREATE DATABASE covid_project;
USE DATABASE covid_project;
CREATE SCHEMA raw_data;
CREATE SCHEMA analytics;

-- Step 2: Warehouse Setup
CREATE WAREHOUSE covid_wh
  WAREHOUSE_SIZE = 'X-SMALL'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;

USE WAREHOUSE covid_wh;
USE DATABASE covid_project;
USE SCHEMA raw_data;