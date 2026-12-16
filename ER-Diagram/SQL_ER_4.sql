/* Safe DDL practice: existing objects only; all temporary changes are reversed. */
USE hospital;

-- ADD, MODIFY, RENAME and DROP a temporary column.
ALTER TABLE patient 
ADD COLUMN practice_temp_code VARCHAR(10);

ALTER TABLE patient 
MODIFY COLUMN practice_temp_code VARCHAR(20);

ALTER TABLE patient 
RENAME COLUMN practice_temp_code TO practice_temp_patient_code;

ALTER TABLE patient 
RENAME COLUMN practice_temp_patient_code TO practice_temp_code;

ALTER TABLE patient 
DROP COLUMN practice_temp_code;

-- Add, modify and remove a temporary doctor column.
ALTER TABLE doctor 
ADD COLUMN practice_temp_fee DECIMAL(10,2) NOT NULL DEFAULT 500.00;

ALTER TABLE doctor 
MODIFY COLUMN practice_temp_fee DECIMAL(12,2) NOT NULL DEFAULT 500.00;

ALTER TABLE doctor 
ALTER COLUMN practice_temp_fee DROP DEFAULT;

ALTER TABLE doctor 
DROP COLUMN practice_temp_fee;

-- Add and drop temporary constraints.
ALTER TABLE patient_bill 
ADD CONSTRAINT chk_practice_temp_amount CHECK (amount >= 0);

ALTER TABLE patient_bill 
DROP CHECK chk_practice_temp_amount;

ALTER TABLE patient 
ADD COLUMN practice_temp_unique VARCHAR(30);

ALTER TABLE patient 
ADD CONSTRAINT uq_practice_temp_unique UNIQUE (practice_temp_unique);

ALTER TABLE patient 
DROP INDEX uq_practice_temp_unique;

ALTER TABLE patient 
DROP COLUMN practice_temp_unique;


-- Rename a table and immediately restore its original name.
RENAME TABLE appointment_note 
TO practice_appointment_note;

RENAME TABLE practice_appointment_note 
TO appointment_note;

-- Verify
DESC patient;
DESC doctor;

-- truncate table
truncate table patient;
truncate table doctor;

-- drop table
drop table patient;
drop table doctor;

-- TRUNCATE and DROP TABLE are intentionally not executed:
-- they destroy existing rows/structures and need a backup to restore.
