/*
  Purpose : Create the healthcare enrollment schema for portfolio demos
  Dialect : PostgreSQL 14+
*/

CREATE TABLE patients (
    patient_id      SERIAL PRIMARY KEY,
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    date_of_birth   DATE,
    gender          VARCHAR(20),
    race            VARCHAR(60),
    zip_code        VARCHAR(10),
    county          VARCHAR(60),
    state           CHAR(2),
    created_at      TIMESTAMP DEFAULT NOW()
);

CREATE TABLE plans (
    plan_id         SERIAL PRIMARY KEY,
    plan_name       VARCHAR(100)  NOT NULL,
    plan_type       VARCHAR(30)   NOT NULL,   -- 'HMO','PPO','EPO','Medicaid','Medicare'
    premium_monthly NUMERIC(10,2),
    coverage_type   VARCHAR(20)               -- 'Individual','Family'
);

CREATE TABLE enrollments (
    enrollment_id     SERIAL PRIMARY KEY,
    patient_id        INT  NOT NULL REFERENCES patients(patient_id),
    plan_id           INT  NOT NULL REFERENCES plans(plan_id),
    effective_date    DATE NOT NULL,
    termination_date  DATE,
    enrollment_status VARCHAR(20) NOT NULL,   -- 'Active','Termed','Pending'
    enrollment_source VARCHAR(50),            -- 'Online','Broker','Direct','Transfer'
    created_at        TIMESTAMP DEFAULT NOW()
);

CREATE TABLE providers (
    provider_id   SERIAL PRIMARY KEY,
    provider_name VARCHAR(100) NOT NULL,
    npi           CHAR(10),
    specialty     VARCHAR(100),
    organization  VARCHAR(100),
    county        VARCHAR(60),
    state         CHAR(2)
);

CREATE TABLE provider_assignments (
    assignment_id SERIAL PRIMARY KEY,
    patient_id    INT  NOT NULL REFERENCES patients(patient_id),
    provider_id   INT  NOT NULL REFERENCES providers(provider_id),
    assigned_date DATE NOT NULL,
    end_date      DATE,
    is_primary    BOOLEAN DEFAULT TRUE
);
