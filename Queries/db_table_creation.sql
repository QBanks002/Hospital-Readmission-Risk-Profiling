-- Database: readmission_db

-- DROP DATABASE IF EXISTS readmission_db;

CREATE DATABASE readmission_db
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'English_United States.1252'
    LC_CTYPE = 'English_United States.1252'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

	CREATE TABLE cms_hospital_readmissions (
    facility_id            VARCHAR(10),
    facility_name          VARCHAR(255),
    address                VARCHAR(255),
    city                   VARCHAR(100),
    state                  VARCHAR(2),
    zip_code               VARCHAR(10),
    county_parish          VARCHAR(100),
    telephone              VARCHAR(20),
    measure_id             VARCHAR(50),
    measure_name           VARCHAR(150),
    compared_to_national   VARCHAR(50),
    denominator            VARCHAR(20),
    score                  VARCHAR(10),
    lower_estimate         VARCHAR(10),
    higher_estimate        VARCHAR(10),
    num_patients           VARCHAR(20),
    num_patients_returned  VARCHAR(20),
    footnote               TEXT,
    start_date             VARCHAR(20),
    end_date               VARCHAR(20)
);

CREATE TABLE patient_encounters (
    age                VARCHAR(20),
    time_in_hospital   INTEGER,
    n_lab_procedures   INTEGER,
    n_procedures       INTEGER,
    n_medications      INTEGER,
    n_outpatient       INTEGER,
    n_inpatient        INTEGER,
    n_emergency        INTEGER,
    medical_specialty  VARCHAR(100),
    diag_1             VARCHAR(10),
    diag_2             VARCHAR(10),
    diag_3             VARCHAR(10),
    glucose_test       VARCHAR(20),
    A1Ctest            VARCHAR(20),
    change             VARCHAR(10),
    diabetes_med       VARCHAR(5),
    readmitted         VARCHAR(5)
);

ALTER TABLE patient_encounters
ALTER COLUMN diag_1 TYPE VARCHAR(100);

ALTER TABLE patient_encounters
ALTER COLUMN diag_2 TYPE VARCHAR(100);

ALTER TABLE patient_encounters
ALTER COLUMN diag_3 TYPE VARCHAR(100);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN score TYPE VARCHAR(50);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN lower_estimate TYPE VARCHAR(50);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN higher_estimate TYPE VARCHAR(50);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN denominator TYPE VARCHAR(50);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN num_patients TYPE VARCHAR(50);

ALTER TABLE cms_hospital_readmissions
ALTER COLUMN num_patients_returned TYPE VARCHAR(50);

SELECT table_name 
FROM information_schema.tables
WHERE table_schema = 'public';

copy patient_encounters 
FROM 'C:\SQL_project\Data\Raw\hospital_readmissions.csv' DELIMITER ',' CSV HEADER;

copy cms_hospital_readmissions 
FROM 'C:\SQL_project\Data\Raw\Unplanned_Hospital_Visits-Hospital.csv' DELIMITER ',' CSV HEADER;

SELECT COUNT(*) FROM patient_encounters;
SELECT COUNT(*) FROM cms_hospital_readmissions;

