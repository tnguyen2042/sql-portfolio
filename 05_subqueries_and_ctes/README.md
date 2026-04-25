# 05 — Subqueries and CTEs

CTEs (`WITH` clauses) break complex logic into named steps that read like prose. Subqueries are better for single-use comparisons. These scripts demonstrate when to use each.

| Script | Pattern | Use Case |
|---|---|---|
| `01_active_member_cte.sql` | Chained CTEs | Multi-step aggregation — isolate → transform → summarize |
| `02_high_risk_demographics.sql` | Subquery in WHERE | Compare each county against an average computed at query time |
| `03_enrollment_funnel.sql` | CTEs + UNION ALL | Pipeline funnel — patients → enrolled → active → PCP assigned |
