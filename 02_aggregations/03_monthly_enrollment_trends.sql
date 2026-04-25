/*
  Purpose : Month-over-month enrollment activity and net change
  Dialect : PostgreSQL 14+
*/

-- New enrollments per month
SELECT
    DATE_TRUNC('month', effective_date)::DATE  AS month_start,
    COUNT(*)                                   AS new_enrollments
FROM enrollments
GROUP BY month_start
ORDER BY month_start;


-- Terminations per month
SELECT
    DATE_TRUNC('month', termination_date)::DATE AS month_start,
    COUNT(*)                                    AS terminations
FROM enrollments
WHERE termination_date IS NOT NULL
GROUP BY month_start
ORDER BY month_start;


-- Net change: new enrollments minus terminations per month
WITH monthly_new AS (
    SELECT
        DATE_TRUNC('month', effective_date)::DATE  AS month_start,
        COUNT(*)                                   AS new_enrollments
    FROM enrollments
    GROUP BY month_start
),
monthly_termed AS (
    SELECT
        DATE_TRUNC('month', termination_date)::DATE AS month_start,
        COUNT(*)                                    AS terminations
    FROM enrollments
    WHERE termination_date IS NOT NULL
    GROUP BY month_start
)
SELECT
    COALESCE(n.month_start, t.month_start)      AS month_start,
    COALESCE(n.new_enrollments, 0)              AS new_enrollments,
    COALESCE(t.terminations, 0)                 AS terminations,
    COALESCE(n.new_enrollments, 0)
      - COALESCE(t.terminations, 0)             AS net_change
FROM monthly_new  n
FULL OUTER JOIN monthly_termed t USING (month_start)
ORDER BY month_start;
