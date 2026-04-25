/*
  Purpose : Audit and standardize missing values in patient demographics
  Dialect : PostgreSQL 14+

  Race and ethnicity are frequently self-reported and left blank.
  Gender strings vary by source ('M', 'Male', 'male').
  This script audits completeness and shows clean transformation patterns.
*/

-- 1. Null audit: completeness by demographic column
SELECT
    COUNT(*)                                                    AS total_patients,
    COUNT(*) FILTER (WHERE gender IS NULL)                      AS null_gender,
    COUNT(*) FILTER (WHERE race IS NULL)                        AS null_race,
    COUNT(*) FILTER (WHERE zip_code IS NULL)                    AS null_zip,
    COUNT(*) FILTER (WHERE date_of_birth IS NULL)               AS null_dob,
    ROUND(100.0 * COUNT(*) FILTER (WHERE race IS NULL)
          / NULLIF(COUNT(*), 0), 1)                             AS pct_missing_race
FROM patients;


-- 2. Standardize gender to 'Male' | 'Female' | 'Unknown'
SELECT
    patient_id,
    gender                        AS raw_gender,
    CASE
        WHEN LOWER(TRIM(gender)) IN ('m', 'male')   THEN 'Male'
        WHEN LOWER(TRIM(gender)) IN ('f', 'female') THEN 'Female'
        ELSE 'Unknown'
    END                           AS gender_std
FROM patients;


-- 3. Replace NULL race/zip with reporting-safe defaults
--    Prefer this in a view or CTE rather than updating source data
SELECT
    patient_id,
    COALESCE(race,     'Not Reported') AS race,
    COALESCE(zip_code, 'Unknown')      AS zip_code
FROM patients;


-- 4. Derive age and age bucket from date_of_birth
SELECT
    patient_id,
    date_of_birth,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth))::INT  AS age_years,
    CASE
        WHEN date_of_birth IS NULL
            THEN 'Unknown'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) < 18
            THEN '0-17'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 18 AND 34
            THEN '18-34'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 35 AND 49
            THEN '35-49'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 50 AND 64
            THEN '50-64'
        ELSE '65+'
    END                                                       AS age_group
FROM patients;
