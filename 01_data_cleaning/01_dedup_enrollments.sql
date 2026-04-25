/*
  Purpose : Identify and remove duplicate enrollment records
  Dialect : PostgreSQL 14+
  Schema  : See schema/01_create_tables.sql

  Enrollment feeds from brokers, the online portal, and direct calls
  sometimes produce duplicate rows for the same member/plan/effective-date.
  This script surfaces duplicates and retains only the most recent row
  (highest enrollment_id = last inserted).
*/

-- 1. Audit: how many duplicates exist?
SELECT
    patient_id,
    plan_id,
    effective_date,
    COUNT(*)         AS record_count
FROM enrollments
GROUP BY patient_id, plan_id, effective_date
HAVING COUNT(*) > 1
ORDER BY record_count DESC;


-- 2. Preview the rows that would be removed
WITH ranked AS (
    SELECT
        enrollment_id,
        patient_id,
        plan_id,
        effective_date,
        enrollment_status,
        ROW_NUMBER() OVER (
            PARTITION BY patient_id, plan_id, effective_date
            ORDER BY enrollment_id DESC   -- keep the latest
        ) AS rn
    FROM enrollments
)
SELECT *
FROM   ranked
WHERE  rn > 1;


-- 3. Delete duplicates (wrapped in a transaction — change ROLLBACK to COMMIT when ready)
BEGIN;

DELETE FROM enrollments
WHERE enrollment_id IN (
    SELECT enrollment_id
    FROM (
        SELECT
            enrollment_id,
            ROW_NUMBER() OVER (
                PARTITION BY patient_id, plan_id, effective_date
                ORDER BY enrollment_id DESC
            ) AS rn
        FROM enrollments
    ) ranked
    WHERE rn > 1
);

-- Confirm row count after delete
SELECT COUNT(*) AS remaining_rows FROM enrollments;

ROLLBACK;  -- swap to COMMIT to make permanent
