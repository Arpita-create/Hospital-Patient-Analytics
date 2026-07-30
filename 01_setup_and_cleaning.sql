/*
  Healthcare data - database setup and cleaning.
  .
*/

DROP DATABASE IF EXISTS healthcare;
CREATE DATABASE healthcare;
USE healthcare;

DROP TABLE IF EXISTS patients;
CREATE TABLE patients (
    patient_id      VARCHAR(15),
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    age             INT,
    gender          VARCHAR(10),
    phone           VARCHAR(40),
    email           VARCHAR(100),
    department      VARCHAR(50),
    diagnosis       VARCHAR(50),
    treatment       VARCHAR(50),
    admission_date  DATE,
    discharge_date  DATE,
    status          VARCHAR(20),
    bill_amount     DECIMAL(10,2)
);

-- MySQL blocks local file loading by default, so enable it first.
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'healthcare_data.csv'
INTO TABLE patients
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'          -- use '\r\n' if the file was saved on Windows
IGNORE 1 ROWS;

-- how many rows loaded (expect 17498)
SELECT COUNT(*) AS total_rows FROM patients;


-- ---------- data quality checks ----------

-- missing values in the main columns
SELECT
    SUM(department IS NULL OR department = '') AS missing_department,
    SUM(diagnosis  IS NULL OR diagnosis  = '') AS missing_diagnosis,
    SUM(bill_amount IS NULL)                    AS missing_bill,
    SUM(age IS NULL)                            AS missing_age
FROM patients;

-- duplicate patient ids
SELECT patient_id, COUNT(*) AS times
FROM patients
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- records where discharge is before admission (a data problem)
SELECT COUNT(*) AS bad_dates
FROM patients
WHERE discharge_date < admission_date;


-- ---------- cleaning / helper columns ----------

-- length of stay in days
ALTER TABLE patients ADD COLUMN length_of_stay INT;
UPDATE patients
SET length_of_stay = DATEDIFF(discharge_date, admission_date);

-- the bad-date rows give negative stays, so blank those out
UPDATE patients
SET length_of_stay = NULL
WHERE length_of_stay < 0;

-- simple age band
ALTER TABLE patients ADD COLUMN age_group VARCHAR(10);
UPDATE patients
SET age_group = CASE
    WHEN age < 18 THEN 'Child'
    WHEN age < 60 THEN 'Adult'
    ELSE 'Senior'
END;

-- quick look after cleaning
SELECT patient_id, age, age_group, department, admission_date, discharge_date, length_of_stay
FROM patients
LIMIT 5;
