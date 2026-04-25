/*
  Purpose : Use chained CTEs to isolate active members before aggregating
  Dialect : PostgreSQL 14+

  CTEs name each logical step, making multi-stage queries read like prose
  instead of deeply nested subqueries.
*/

WITH active_members AS (
    -- Step 1: isolate active enrollment records with patient and plan context
    SELECT
        pt.patient_id,
        pt.date_of_birth,
        pt.race,
        pt.county,
        p.plan_type,
        e.effective_date
    FROM patients    pt
    JOIN enrollments  e  USING (patient_id)
    JOIN plans        p  USING (plan_id)
    WHERE e.enrollment_status = 'Active'
),
age_groups AS (
    -- Step 2: derive age bucket from DOB
    SELECT
        patient_id,
        plan_type,
        county,
        CASE
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) < 18
                THEN '0-17'
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 18 AND 34
                THEN '18-34'
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 35 AND 49
                THEN '35-49'
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) BETWEEN 50 AND 64
                THEN '50-64'
            ELSE '65+'
        END AS age_group
    FROM active_members
)
-- Step 3: aggregate
SELECT
    plan_type,
    age_group,
    COUNT(*) AS members
FROM age_groups
GROUP BY plan_type, age_group
ORDER BY plan_type, age_group;
