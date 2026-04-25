/*
  Purpose : Calculate days between consecutive enrollments per member using LAG
  Dialect : PostgreSQL 14+
  Use case: Identify re-enrollment gaps to support continuity-of-care reporting
*/

SELECT
    patient_id,
    plan_id,
    effective_date,
    termination_date,
    LAG(termination_date) OVER (
        PARTITION BY patient_id
        ORDER BY effective_date
    )                                              AS prev_termination_date,
    effective_date - LAG(termination_date) OVER (
        PARTITION BY patient_id
        ORDER BY effective_date
    )                                              AS gap_days,
    CASE
        WHEN effective_date - LAG(termination_date) OVER (
                PARTITION BY patient_id ORDER BY effective_date
             ) <= 1
            THEN 'Continuous'
        WHEN effective_date - LAG(termination_date) OVER (
                PARTITION BY patient_id ORDER BY effective_date
             ) <= 90
            THEN 'Short gap (<=90d)'
        ELSE 'Long gap (>90d)'
    END                                            AS continuity_status
FROM enrollments
ORDER BY patient_id, effective_date;
