/*
  Purpose : Summarize current enrollment counts by plan and status
  Dialect : PostgreSQL 14+
*/

-- Active enrollment count by plan type
SELECT
    p.plan_type,
    COUNT(e.enrollment_id)           AS active_members,
    ROUND(AVG(p.premium_monthly), 2) AS avg_premium
FROM enrollments e
JOIN plans p USING (plan_id)
WHERE e.enrollment_status = 'Active'
GROUP BY p.plan_type
ORDER BY active_members DESC;


-- Full breakdown: plan name × status
SELECT
    p.plan_name,
    p.plan_type,
    e.enrollment_status,
    COUNT(e.enrollment_id)           AS member_count
FROM enrollments e
JOIN plans p USING (plan_id)
GROUP BY p.plan_name, p.plan_type, e.enrollment_status
ORDER BY p.plan_name, e.enrollment_status;


-- Enrollment source share (window function on an aggregate — no subquery needed)
SELECT
    enrollment_source,
    COUNT(*)                                            AS enrollments,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_total
FROM enrollments
GROUP BY enrollment_source
ORDER BY enrollments DESC;
