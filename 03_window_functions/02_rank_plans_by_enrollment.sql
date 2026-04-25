/*
  Purpose : Rank plans by active member count within each plan type
  Dialect : PostgreSQL 14+
*/

WITH plan_counts AS (
    SELECT
        p.plan_id,
        p.plan_name,
        p.plan_type,
        COUNT(e.enrollment_id)  AS active_members
    FROM plans p
    LEFT JOIN enrollments e
           ON e.plan_id = p.plan_id
          AND e.enrollment_status = 'Active'
    GROUP BY p.plan_id, p.plan_name, p.plan_type
)
SELECT
    plan_name,
    plan_type,
    active_members,
    RANK()       OVER (PARTITION BY plan_type ORDER BY active_members DESC) AS rank_within_type,
    DENSE_RANK() OVER (ORDER BY active_members DESC)                        AS overall_rank,
    ROUND(
        100.0 * active_members
              / NULLIF(SUM(active_members) OVER (PARTITION BY plan_type), 0),
        1
    )                                                                       AS pct_of_type
FROM plan_counts
ORDER BY plan_type, rank_within_type;
