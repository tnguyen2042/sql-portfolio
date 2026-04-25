# 01 — Data Cleaning

Healthcare enrollment data arrives from multiple sources (online portal, broker feeds, direct phone enrollment), each with its own formatting quirks. These scripts address the three most common issues.

| Script | Technique | Business Problem |
|---|---|---|
| `01_dedup_enrollments.sql` | `ROW_NUMBER() OVER PARTITION BY` | Duplicate rows from multi-source ingestion |
| `02_handle_null_demographics.sql` | `COALESCE`, `CASE`, `FILTER (WHERE ...)` | Missing race/gender/zip in self-reported fields |
| `03_standardize_dates.sql` | `DATE_TRUNC`, `EXTRACT`, `AGE()` | Inconsistent date formats, invalid date ranges |
