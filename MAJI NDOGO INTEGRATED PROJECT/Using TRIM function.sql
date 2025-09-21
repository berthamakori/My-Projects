SET SQL_SAFE_UPDATES = 0;
UPDATE employee
SET phone_number = RTRIM(phone_number);

SELECT
phone_number
FROM
employee;