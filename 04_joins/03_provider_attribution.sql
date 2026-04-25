/*
  Purpose : Link active members to their primary care provider (PCP)
  Dialect : PostgreSQL 14+
  Use case: Provider panel reports, attribution for quality measures
*/

SELECT
    pt.patient_id,
    pt.first_name || ' ' || pt.last_name  AS member_name,
    pt.county                             AS member_county,
    p.plan_type,
    pr.provider_name                      AS pcp_name,
    pr.specialty,
    pr.organization,
    pr.county                             AS provider_county,
    pa.assigned_date
FROM patients               pt
JOIN enrollments             e   USING (patient_id)
JOIN plans                   p   USING (plan_id)
LEFT JOIN provider_assignments pa
       ON pa.patient_id  = pt.patient_id
      AND pa.is_primary  = TRUE
      AND pa.end_date    IS NULL
LEFT JOIN providers          pr  ON pr.provider_id = pa.provider_id
WHERE e.enrollment_status = 'Active'
ORDER BY pr.provider_name NULLS LAST, pt.last_name;
