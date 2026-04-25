/*
  Purpose : Seed realistic sample data for portfolio demos
  Dialect : PostgreSQL 14+
  Note    : All names and identifiers are fictional.
*/

-- Plans
INSERT INTO plans (plan_name, plan_type, premium_monthly, coverage_type) VALUES
  ('Horizon HMO Basic',         'HMO',      280.00, 'Individual'),
  ('Horizon HMO Plus',          'HMO',      420.00, 'Family'),
  ('BlueCross PPO Standard',    'PPO',      510.00, 'Individual'),
  ('BlueCross PPO Premier',     'PPO',      740.00, 'Family'),
  ('MediCare Advantage Gold',   'Medicare', 195.00, 'Individual'),
  ('State Medicaid Plan A',     'Medicaid',   0.00, 'Individual'),
  ('State Medicaid Plan B',     'Medicaid',   0.00, 'Family'),
  ('Aetna EPO Select',          'EPO',      380.00, 'Individual');

-- Patients
INSERT INTO patients (first_name, last_name, date_of_birth, gender, race, zip_code, county, state) VALUES
  ('Maria',    'Santos',    '1985-03-12', 'Female', 'Hispanic or Latino',        '92701', 'Orange',        'CA'),
  ('James',    'Okafor',    '1972-07-28', 'Male',   'Black or African American', '90001', 'Los Angeles',   'CA'),
  ('Linda',    'Chen',      '1990-11-05', 'Female', 'Asian',                     '94103', 'San Francisco', 'CA'),
  ('Robert',   'Williams',  '1958-01-19', 'Male',   'White',                     '90210', 'Los Angeles',   'CA'),
  ('Patricia', 'Nguyen',    '1968-09-30', 'Female', 'Asian',                     '92614', 'Orange',        'CA'),
  ('Carlos',   'Reyes',     '2001-04-22', 'Male',   'Hispanic or Latino',        '91766', 'Los Angeles',   'CA'),
  ('Angela',   'Thompson',  '1945-06-14', 'Female', 'White',                     '92868', 'Orange',        'CA'),
  ('David',    'Park',      '1980-12-03', 'Male',   'Asian',                     '90040', 'Los Angeles',   'CA'),
  ('Susan',    'Martinez',  '1993-08-17', 'Female', 'Hispanic or Latino',        '92835', 'Orange',        'CA'),
  ('Kevin',    'Brown',     '1976-02-25', 'Male',   NULL,                        NULL,    'Riverside',     'CA'),
  ('Joyce',    'Lee',       '1988-05-09', 'Female', 'Asian',                     '91801', 'Los Angeles',   'CA'),
  ('Thomas',   'Garcia',    '1952-10-31', 'Male',   'Hispanic or Latino',        '90022', 'Los Angeles',   'CA'),
  ('Nancy',    'Wilson',    '1965-07-07', 'Female', 'White',                     '92701', 'Orange',        'CA'),
  ('Steven',   'Kim',       '1999-03-18', 'Male',   'Asian',                     '90027', 'Los Angeles',   'CA'),
  ('Dorothy',  'Harris',    '1940-11-22', 'Female', 'Black or African American', '92805', 'Orange',        'CA');

-- Enrollments (mix of active, termed, and intentional duplicates for the cleaning demo)
INSERT INTO enrollments (patient_id, plan_id, effective_date, termination_date, enrollment_status, enrollment_source) VALUES
  (1,  1, '2022-01-01', NULL,         'Active', 'Online'),
  (2,  6, '2021-06-01', NULL,         'Active', 'Direct'),
  (3,  3, '2023-03-01', NULL,         'Active', 'Broker'),
  (4,  5, '2020-07-01', NULL,         'Active', 'Direct'),
  (5,  1, '2022-09-01', '2023-08-31', 'Termed', 'Online'),
  (5,  3, '2023-09-01', NULL,         'Active', 'Broker'),
  (6,  6, '2023-01-01', NULL,         'Active', 'Direct'),
  (7,  5, '2019-01-01', NULL,         'Active', 'Direct'),
  (8,  8, '2023-06-01', NULL,         'Active', 'Online'),
  (9,  2, '2022-04-01', '2023-03-31', 'Termed', 'Broker'),
  (10, 6, '2021-01-01', NULL,         'Active', 'Direct'),
  (11, 3, '2022-11-01', NULL,         'Active', 'Online'),
  (12, 7, '2020-03-01', NULL,         'Active', 'Direct'),
  (13, 1, '2023-02-01', NULL,         'Active', 'Broker'),
  (14, 1, '2023-07-01', NULL,         'Active', 'Online'),
  (15, 5, '2018-09-01', NULL,         'Active', 'Direct'),
  -- Intentional duplicates for the data cleaning demo
  (1,  1, '2022-01-01', NULL,         'Active', 'Online'),
  (3,  3, '2023-03-01', NULL,         'Active', 'Broker');

-- Providers
INSERT INTO providers (provider_name, npi, specialty, organization, county, state) VALUES
  ('Dr. Rachel Kim',   '1234567890', 'Family Medicine',   'OC Health Partners',  'Orange',      'CA'),
  ('Dr. Marcus Webb',  '2345678901', 'Internal Medicine', 'LA Care Medical Grp', 'Los Angeles', 'CA'),
  ('Dr. Anita Patel',  '3456789012', 'Geriatrics',        'SoCal Senior Health', 'Orange',      'CA'),
  ('Dr. John Nguyen',  '4567890123', 'Pediatrics',        'Kids First Clinic',   'Los Angeles', 'CA'),
  ('Dr. Sarah Ellis',  '5678901234', 'OB/GYN',            'WomenCare LA',        'Los Angeles', 'CA');

-- Provider assignments
INSERT INTO provider_assignments (patient_id, provider_id, assigned_date, end_date, is_primary) VALUES
  (1,  1, '2022-01-01', NULL,         TRUE),
  (2,  2, '2021-06-01', NULL,         TRUE),
  (3,  2, '2023-03-01', NULL,         TRUE),
  (4,  3, '2020-07-01', NULL,         TRUE),
  (5,  1, '2023-09-01', NULL,         TRUE),
  (6,  4, '2023-01-01', NULL,         TRUE),
  (7,  3, '2019-01-01', NULL,         TRUE),
  (8,  2, '2023-06-01', NULL,         TRUE),
  (9,  5, '2022-04-01', '2023-03-31', TRUE),
  (10, 2, '2021-01-01', NULL,         TRUE),
  (11, 1, '2022-11-01', NULL,         TRUE),
  (12, 2, '2020-03-01', NULL,         TRUE),
  (13, 1, '2023-02-01', NULL,         TRUE),
  (14, 4, '2023-07-01', NULL,         TRUE),
  (15, 3, '2018-09-01', NULL,         TRUE);
