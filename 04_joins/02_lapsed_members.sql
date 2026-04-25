/*
  Purpose : Identify members with no active enrollment (lapsed)
  Dialect : PostgreSQL 14+
  Use case: Outreach lists for re-engagement campaigns
*/

-- Approach 1: subquery in WHERE (readable for analysts)
SELECT
    pt.patient_id,
    pt.first_name || ' ' || pt.last_name  AS member_name,
    pt.county,
    MAX(e.termination_date)               AS last_termination_date,
    CURRENT_DATE - MAX(e.termination_date) AS days_since_termed
FROM patients    pt
JOIN enrollments  e  USING (patient_id)
WHERE e.enrollment_status = 'Termed'
  AND pt.patient_id NOT IN (
      SELECT patient_id FROM enrollments WHERE enrollment_status = 'Active'
  )
GROUP BY pt.patient_id, pt.first_name, pt.last_name, pt.county
ORDER BY days_since_termed DESC;


-- Approach 2: LEFT JOIN (often more efficient at scale)
SELECT
    pt.patient_id,
    pt.first_name || ' ' || pt.last_name  AS member_name,
    pt.county,
    active_e.enrollment_id                AS active_enrollment_id  -- NULL means no active record
FROM patients    pt
LEFT JOIN enrollments active_e
       ON active_e.patient_id    = pt.patient_id
      AND active_e.enrollment_status = 'Active'
WHERE active_e.enrollment_id IS NULL
ORDER BY pt.patient_id;
