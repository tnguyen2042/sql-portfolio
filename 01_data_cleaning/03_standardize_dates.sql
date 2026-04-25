/*
  Purpose : Extract date parts and validate date logic in enrollment records
  Dialect : PostgreSQL 14+
*/

-- 1. Extract year, month, quarter from effective_date
SELECT
    enrollment_id,
    effective_date,
    EXTRACT(YEAR    FROM effective_date)::INT     AS enrollment_year,
    EXTRACT(MONTH   FROM effective_date)::INT     AS enrollment_month,
    EXTRACT(QUARTER FROM effective_date)::INT     AS enrollment_quarter,
    TO_CHAR(effective_date, 'YYYY-MM')            AS year_month,
    DATE_TRUNC('month', effective_date)::DATE     AS month_start
FROM enrollments;


-- 2. Flag records where termination_date precedes effective_date (data quality issue)
SELECT
    enrollment_id,
    patient_id,
    effective_date,
    termination_date,
    termination_date - effective_date             AS negative_duration_days
FROM enrollments
WHERE termination_date IS NOT NULL
  AND termination_date < effective_date;


-- 3. Calculate coverage duration for all members
SELECT
    e.enrollment_id,
    e.patient_id,
    e.effective_date,
    e.termination_date,
    COALESCE(e.termination_date, CURRENT_DATE) - e.effective_date
                                                  AS coverage_days,
    ROUND(
        (COALESCE(e.termination_date, CURRENT_DATE) - e.effective_date) / 30.44, 1
    )                                             AS coverage_months,
    CASE
        WHEN e.termination_date IS NULL THEN 'Active'
        ELSE 'Termed'
    END                                           AS member_status
FROM enrollments e
ORDER BY coverage_days DESC;
