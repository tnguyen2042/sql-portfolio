# 02 — Aggregations

GROUP BY is foundational to enrollment reporting. These scripts cover the three most common aggregation patterns in healthcare analytics.

| Script | Key Functions | Output |
|---|---|---|
| `01_enrollment_summary.sql` | `COUNT`, `AVG`, window `SUM() OVER()` | Members by plan, status, and source |
| `02_demographic_breakdown.sql` | `CASE`, `COALESCE`, `COUNT` | Age, race/ethnicity, and gender distributions |
| `03_monthly_enrollment_trends.sql` | `DATE_TRUNC`, `FULL OUTER JOIN`, CTE | New enrollments, terminations, and net change over time |
