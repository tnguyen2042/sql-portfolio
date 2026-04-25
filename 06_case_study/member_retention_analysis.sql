/*
  Purpose : End-to-end member retention analysis
  Dialect : PostgreSQL 14+
  Schema  : See schema/01_create_tables.sql

  Answers three questions:
    1. Which plan types and member segments have the lowest retention?
    2. How are termination rates trending month over month?
    3. Which counties fall below the average retention rate?
*/


-- =============================================================
-- SECTION 1: Overall retention snapshot by plan type
-- =============================================================

SELECT
    p.plan_type,
    COUNT(e.enrollment_id)                                                   AS total_enrolled,
    COUNT(e.enrollment_id) FILTER (WHERE e.enrollment_status = 'Active')     AS active,
    COUNT(e.enrollment_id) FILTER (WHERE e.enrollment_status = 'Termed')     AS termed,
    ROUND(
        100.0 * COUNT(e.enrollment_id) FILTER (WHERE e.enrollment_status = 'Active')
              / NULLIF(COUNT(e.enrollment_id), 0),
        1
    )                                                                        AS retention_rate_pct
FROM enrollments e
JOIN plans p USING (plan_id)
GROUP BY p.plan_type
ORDER BY retention_rate_pct;


-- =============================================================
-- SECTION 2: Retention by age group and plan type
-- =============================================================

WITH member_status AS (
    SELECT
        pt.patient_id,
        CASE
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) < 35
                THEN 'Under 35'
            WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) BETWEEN 35 AND 64
                THEN '35-64'
            ELSE '65+'
        END               AS age_group,
        p.plan_type,
        e.enrollment_status
    FROM patients    pt
    JOIN enrollments  e  USING (patient_id)
    JOIN plans        p  USING (plan_id)
)
SELECT
    age_group,
    plan_type,
    COUNT(*)                                                                  AS total,
    COUNT(*) FILTER (WHERE enrollment_status = 'Active')                      AS active,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE enrollment_status = 'Active')
              / NULLIF(COUNT(*), 0),
        1
    )                                                                         AS retention_pct
FROM member_status
GROUP BY age_group, plan_type
ORDER BY retention_pct;


-- =============================================================
-- SECTION 3: Monthly termination trend with MoM change
-- =============================================================

WITH monthly_terms AS (
    SELECT
        DATE_TRUNC('month', termination_date)::DATE  AS term_month,
        COUNT(*)                                     AS terminations
    FROM enrollments
    WHERE termination_date IS NOT NULL
    GROUP BY term_month
)
SELECT
    term_month,
    terminations,
    LAG(terminations) OVER (ORDER BY term_month)                              AS prev_month_terms,
    terminations - LAG(terminations) OVER (ORDER BY term_month)               AS mom_change,
    ROUND(
        100.0 * (terminations - LAG(terminations) OVER (ORDER BY term_month))
              / NULLIF(LAG(terminations) OVER (ORDER BY term_month), 0),
        1
    )                                                                         AS mom_pct_change
FROM monthly_terms
ORDER BY term_month;


-- =============================================================
-- SECTION 4: County-level retention — flag below-average counties
-- =============================================================

WITH county_retention AS (
    SELECT
        pt.county,
        COUNT(e.enrollment_id)                                                AS total_enrolled,
        COUNT(e.enrollment_id) FILTER (WHERE e.enrollment_status = 'Active') AS active,
        ROUND(
            100.0 * COUNT(e.enrollment_id) FILTER (WHERE e.enrollment_status = 'Active')
                  / NULLIF(COUNT(e.enrollment_id), 0),
            1
        )                                                                     AS retention_pct
    FROM patients    pt
    JOIN enrollments  e  USING (patient_id)
    WHERE pt.county IS NOT NULL
    GROUP BY pt.county
),
avg_retention AS (
    SELECT ROUND(AVG(retention_pct), 1) AS avg_pct
    FROM county_retention
)
SELECT
    cr.county,
    cr.total_enrolled,
    cr.active,
    cr.retention_pct,
    ar.avg_pct                                                                AS overall_avg_pct,
    CASE
        WHEN cr.retention_pct < ar.avg_pct THEN 'Below average -- review needed'
        ELSE 'On target'
    END                                                                       AS status
FROM county_retention  cr
CROSS JOIN avg_retention ar
ORDER BY cr.retention_pct;
