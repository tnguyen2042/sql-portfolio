# Schema

Five tables model a simplified healthcare enrollment system.

## Entity Relationships

```
patients ──< enrollments >── plans
patients ──< provider_assignments >── providers
```

## Tables

| Table | Rows (seed) | Key Columns |
|---|---|---|
| `patients` | 15 | patient_id, date_of_birth, gender, race, zip_code |
| `plans` | 8 | plan_id, plan_type, premium_monthly |
| `enrollments` | 18 | enrollment_id, patient_id, plan_id, effective_date, enrollment_status |
| `providers` | 5 | provider_id, npi, specialty |
| `provider_assignments` | 15 | patient_id, provider_id, assigned_date, is_primary |

## Setup

```bash
createdb healthcare_portfolio
psql -d healthcare_portfolio -f 01_create_tables.sql
psql -d healthcare_portfolio -f 02_seed_data.sql
```
