# SQL Portfolio — Healthcare Enrollment Analytics

**Dialect:** PostgreSQL 14+  
**Domain:** Healthcare — member enrollment, plan data, and patient demographics

---

## About

I'm a data analyst with hands-on experience in SQL and Excel, and an M.S. in Information Technology (Data Science concentration). My day-to-day work centers on healthcare enrollment and demographics data — cleaning messy feeds, tracking plan membership over time, and surfacing trends for operational and compliance reporting.

This repository showcases the SQL skills I use most, applied to a realistic healthcare dataset.

---

## Skills Demonstrated

| Topic | Folder | What You'll Find |
|---|---|---|
| Data Cleaning | `01_data_cleaning/` | Deduplication, null handling, date standardization |
| Aggregations | `02_aggregations/` | Enrollment counts, demographic distributions, trend analysis |
| Window Functions | `03_window_functions/` | Running totals, ranking, LAG/LEAD for tenure |
| Joins | `04_joins/` | Multi-table queries, left joins for gap analysis |
| Subqueries & CTEs | `05_subqueries_and_ctes/` | Layered logic, multi-step analysis |
| Case Study | `06_case_study/` | End-to-end member retention analysis |

---

## Dataset

All scripts run against a fictional but realistic healthcare enrollment schema:

| Table | Description |
|---|---|
| `patients` | Demographics: DOB, gender, race, zip, county |
| `plans` | Plan catalog: type (HMO/PPO/Medicaid/Medicare), premium |
| `enrollments` | Membership records: effective/term dates, status, source |
| `providers` | Physician directory: NPI, specialty, organization |
| `provider_assignments` | Patient-to-PCP assignments |

See [`schema/`](schema/) for CREATE TABLE statements and sample seed data.

---

## How to Run

1. Install [PostgreSQL](https://www.postgresql.org/download/) (14+)
2. Create a database: `createdb healthcare_portfolio`
3. Load the schema and seed data:
   ```bash
   psql -d healthcare_portfolio -f schema/01_create_tables.sql
   psql -d healthcare_portfolio -f schema/02_seed_data.sql
   ```
4. Run any script:
   ```bash
   psql -d healthcare_portfolio -f 01_data_cleaning/01_dedup_enrollments.sql
   ```

---

## Contact

[LinkedIn]([https://linkedin.com/in/your-profile](https://www.linkedin.com/in/tnguyen2042/)) · tnguyen2042@gmail.com
