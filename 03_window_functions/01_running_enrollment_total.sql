/*
  Purpose : Running total and rolling average of new enrollments over time
  Dialect : PostgreSQL 14+
*/

WITH monthly AS (
    SELECT
        DATE_TRUNC('month', effective_date)::DATE  AS month_start,
        COUNT(*)                                   AS new_enrollments
    FROM enrollments
    GROUP BY month_start
)
SELECT
    month_start,
    new_enrollments,
    SUM(new_enrollments) OVER (
        ORDER BY month_start
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                              AS running_total,
    ROUND(AVG(new_enrollments) OVER (
        ORDER BY month_start
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 1)                                          AS rolling_3mo_avg
FROM monthly
ORDER BY month_start;
