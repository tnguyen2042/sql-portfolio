/*
  Purpose : Multi-step CTE showing the enrollment pipeline
            from total patients -> enrolled -> active -> PCP assigned
  Dialect : PostgreSQL 14+
  Use case: Operational dashboard — how many members are "fully enrolled"
*/

WITH all_patients AS (
    SELECT COUNT(*) AS cnt FROM patients
),
ever_enrolled AS (
    SELECT COUNT(DISTINCT patient_id) AS cnt FROM enrollments
),
currently_active AS (
    SELECT COUNT(DISTINCT patient_id) AS cnt
    FROM enrollments
    WHERE enrollment_status = 'Active'
),
active_with_pcp AS (
    SELECT COUNT(DISTINCT e.patient_id) AS cnt
    FROM enrollments e
    JOIN provider_assignments pa
      ON pa.patient_id = e.patient_id
     AND pa.is_primary = TRUE
     AND pa.end_date   IS NULL
    WHERE e.enrollment_status = 'Active'
)
SELECT 'Total patients'        AS stage,
       (SELECT cnt FROM all_patients)    AS members,
       100.0                             AS pct_of_total
UNION ALL
SELECT 'Ever enrolled',
       (SELECT cnt FROM ever_enrolled),
       ROUND(100.0 * (SELECT cnt FROM ever_enrolled)
                   / NULLIF((SELECT cnt FROM all_patients), 0), 1)
UNION ALL
SELECT 'Currently active',
       (SELECT cnt FROM currently_active),
       ROUND(100.0 * (SELECT cnt FROM currently_active)
                   / NULLIF((SELECT cnt FROM all_patients), 0), 1)
UNION ALL
SELECT 'Active + PCP assigned',
       (SELECT cnt FROM active_with_pcp),
       ROUND(100.0 * (SELECT cnt FROM active_with_pcp)
                   / NULLIF((SELECT cnt FROM all_patients), 0), 1)
ORDER BY members DESC;
