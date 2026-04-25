# 03 — Window Functions

Window functions calculate across related rows without collapsing the result set — essential for trend analysis, ranking, and longitudinal member tracking.

| Script | Functions | Use Case |
|---|---|---|
| `01_running_enrollment_total.sql` | `SUM() OVER`, `AVG() OVER` | Cumulative count and 3-month rolling average |
| `02_rank_plans_by_enrollment.sql` | `RANK()`, `DENSE_RANK()`, `SUM() OVER PARTITION BY` | Plan performance rankings within and across types |
| `03_member_tenure_lag.sql` | `LAG()` | Re-enrollment gap analysis for continuity-of-care |
