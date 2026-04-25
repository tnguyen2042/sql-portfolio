/*
  Purpose : Identify counties with above-average senior (65+) enrollment
  Dialect : PostgreSQL 14+
  Use case: Target counties for Medicare outreach or senior health programs
*/

SELECT
    county_summary.county,
    county_summary.total_active,
    county_summary.senior_members,
    ROUND(
        100.0 * county_summary.senior_members
              / NULLIF(county_summary.total_active, 0),
        1
    ) AS pct_seniors
FROM (
    -- Subquery: compute counts per county
    SELECT
        pt.county,
        COUNT(*)                                              AS total_active,
        COUNT(*) FILTER (
            WHERE EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) >= 65
        )                                                     AS senior_members
    FROM patients pt
    JOIN enrollments e USING (patient_id)
    WHERE e.enrollment_status = 'Active'
      AND pt.county IS NOT NULL
    GROUP BY pt.county
) AS county_summary
WHERE county_summary.senior_members > (
    -- Nested subquery: compute the average senior count across all counties
    SELECT AVG(senior_ct)
    FROM (
        SELECT COUNT(*) FILTER (
            WHERE EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt2.date_of_birth)) >= 65
        ) AS senior_ct
        FROM patients pt2
        JOIN enrollments e2 USING (patient_id)
        WHERE e2.enrollment_status = 'Active'
        GROUP BY pt2.county
    ) avg_sub
)
ORDER BY pct_seniors DESC;
