/*
  Purpose : Distribution of active members by key demographics
  Dialect : PostgreSQL 14+
*/

-- Age group distribution among active members
SELECT
    CASE
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) < 18
            THEN '0-17'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) BETWEEN 18 AND 34
            THEN '18-34'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) BETWEEN 35 AND 49
            THEN '35-49'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth)) BETWEEN 50 AND 64
            THEN '50-64'
        ELSE '65+'
    END                                                 AS age_group,
    COUNT(*)                                            AS members,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM patients pt
JOIN enrollments e USING (patient_id)
WHERE e.enrollment_status = 'Active'
GROUP BY age_group
ORDER BY age_group;


-- Race/ethnicity breakdown with null handling
SELECT
    COALESCE(pt.race, 'Not Reported')                   AS race_ethnicity,
    COUNT(*)                                            AS members,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM patients pt
JOIN enrollments e USING (patient_id)
WHERE e.enrollment_status = 'Active'
GROUP BY race_ethnicity
ORDER BY members DESC;


-- Gender × plan type cross-tab (useful for utilization reporting)
SELECT
    CASE
        WHEN LOWER(TRIM(pt.gender)) IN ('f', 'female') THEN 'Female'
        WHEN LOWER(TRIM(pt.gender)) IN ('m', 'male')   THEN 'Male'
        ELSE 'Unknown'
    END                                                 AS gender,
    p.plan_type,
    COUNT(*)                                            AS members
FROM patients pt
JOIN enrollments e USING (patient_id)
JOIN plans p      USING (plan_id)
WHERE e.enrollment_status = 'Active'
GROUP BY gender, p.plan_type
ORDER BY gender, p.plan_type;
