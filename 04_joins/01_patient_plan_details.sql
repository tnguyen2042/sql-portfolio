/*
  Purpose : Build a full active member roster by joining patients, enrollments, and plans
  Dialect : PostgreSQL 14+
*/

SELECT
    pt.patient_id,
    pt.first_name || ' ' || pt.last_name                          AS member_name,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, pt.date_of_birth))::INT   AS age,
    COALESCE(pt.race, 'Not Reported')                             AS race,
    pt.county,
    p.plan_name,
    p.plan_type,
    e.effective_date,
    e.termination_date,
    e.enrollment_status,
    e.enrollment_source
FROM patients    pt
JOIN enrollments  e  USING (patient_id)
JOIN plans        p  USING (plan_id)
WHERE e.enrollment_status = 'Active'
ORDER BY pt.last_name, pt.first_name;
