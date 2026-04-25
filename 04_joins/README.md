# 04 — Joins

These scripts link the five schema tables to answer operational questions about member rosters, lapses, and provider attribution.

| Script | Join Types | Use Case |
|---|---|---|
| `01_patient_plan_details.sql` | INNER JOIN × 2 | Full active member roster |
| `02_lapsed_members.sql` | LEFT JOIN + NOT IN subquery | Re-engagement outreach list |
| `03_provider_attribution.sql` | INNER + LEFT JOIN × 2 | PCP panel report for quality attribution |
