USE medical_data_history;
SHOW tables;

-- Change the column name attending_doctor_id to doctor_id
ALTER TABLE admissions
RENAME COLUMN attending_doctor_id TO doctor_id;

-- 1. Show first name, last name, and gender of patients who's gender is 'M'
SELECT first_name, last_name, gender
FROM patients 
WHERE gender = "M"
ORDER BY first_name;

-- 2. Show first name and last name of patients who does not have allergies.
SELECT first_name, last_name, allergies
FROM patients
WHERE allergies IS NULL
OR allergies = "";

-- 3. Show first name of patients that start with the letter 'C'
SELECT first_name FROM patients 
WHERE first_name like "C%";

-- 4. Show first name and last name of patients that weight within the range of 100 to 120 (inclusive)
SELECT first_name, last_name, weight
FROM patients
WHERE weight BETWEEN 100 AND 120 
ORDER BY weight;

-- 5. Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'
UPDATE patients
SET allergies = "NKA"
WHERE allergies is NUll or allergies = "";

-- 6. Show first name and last name concatenated into one column to show their full name.
SELECT concat(first_name, " ", last_name) as full_name 
FROM patients
ORDER BY full_name;

-- 7. Show first name, last name, and the full province name of each patient.
SELECT p.first_name, p.last_name, pn.province_name
FROM patients as p
INNER JOIN province_names as pn
ON p.province_id = pn.province_id
ORDER BY pn.province_name;

-- 8. Show how many patients have a birth_date with 2010 as the birth year.
SELECT year(birth_date) as year_2010, count(*) as total_patients
FROM patients
WHERE year(birth_date) = 2010
GROUP BY year(birth_date);

-- 9. Show the first_name, last_name, and height of the patient with the greatest height.
SELECT first_name, last_name, height
FROM patients 
ORDER BY height desc
LIMIT 1;

-- or

-- if their are duplcate values
WITH abc as
(SELECT *, dense_rank() OVER (ORDER BY height desc) as drank
FROM patients)
SELECT first_name, last_name, height 
FROM abc
WHERE drank = 1;

-- 10. Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000
SELECT * FROM patients
WHERE patient_id in (1, 45, 534, 879, 1000);

-- 11. Show the total number of admissions
SELECT COUNT(*) as total_admissions
FROM admissions;

-- 12. Show all the columns from admissions where the patient was admitted and discharged on the same day.
SELECT * FROM admissions
WHERE admission_date = discharge_date;

-- 13. Show the total number of admissions for patient_id 579.
SELECT count(*) as Total_admissions
FROM admissions
WHERE patient_id = 579;

-- 14. Based on the cities that our patients live in, show unique cities that are in province_id 'NS'?
SELECT distinct(city) 
FROM patients
WHERE province_id = "NS";

-- 15. Write a query to find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70
SELECT first_name, last_name, birth_date 
FROM patients
WHERE height > 160 and weight > 70
ORDER BY first_name;

-- 16. Show unique birth years from patients and order them by ascending.
SELECT distinct(YEAR(birth_date)) as Year
FROM patients
ORDER BY Year asc;

-- 17. Show unique first names from the patients table which only occurs once in the list.
SELECT first_name 
FROM patients
GROUP BY first_name
HAVING count(*) = 1
ORDER BY first_name;

-- 18. Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.
SELECT patient_id, first_name 
FROM patients
WHERE first_name like "s%"
AND first_name like "%s"
AND length(first_name) >= 6;

-- 19. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.   Primary diagnosis is stored in the admissions table.
SELECT p.patient_id, p.first_name, p.last_name, a.diagnosis
FROM patients as p
INNER JOIN admissions as a
on p.patient_id = a.patient_id
where a.diagnosis = "Dementia";

-- 20. Display every patient's first_name. Order the list by the length of each name and then by alphbetically.
SELECT first_name 
FROM patients
ORDER BY length(first_name), first_name;

-- 21. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
SELECT
COUNT(CASE WHEN gender = "M" THEN 1 END) as male_patients,
COUNT(CASE WHEN gender = "F" THEN 1 END) AS female_patients
FROM patients;

-- 22. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.
SELECT 
COUNT(CASE WHEN gender = "M" then 1 END) as male_patients,
COUNT(CASE WHEN gender = "F" then 1 END) as female_patients
FROM patients;

-- 23. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
SELECT patient_id, diagnosis 
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

-- 24. Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
SELECT city, count(patient_id) as Total
FROM patients
GROUP BY city
ORDER BY Total desc, city asc;

-- 25. Show first name, last name and role of every person that is either patient or doctor.    The roles are either "Patient" or "Doctor"
SELECT first_name, last_name, "Patient" as Role
FROM patients
UNION ALL
SELECT first_name, last_name, "Doctor" as Role
FROM doctors;

-- 26. Show all allergies ordered by popularity. Remove NULL values from query.
SELECT allergies, count(*) as total
FROM patients
WHERE allergies <>"NKA"   -- Null values replaced with "NKA" 
GROUP BY allergies ORDER BY total desc;

-- 27. Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.
SELECT first_name, last_name, birth_date
FROM patients
WHERE birth_date between "1970-01-01" and "1979-12-31"
ORDER BY birth_date asc;

-- 28. We want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. Separate the last_name and first_name with a comma. Order the list by the first_name in decending order    EX: SMITH,jane
SELECT concat(upper(last_name), ",", lower(first_name)) as full_name
FROM patients
ORDER BY first_name desc; 

-- 29. Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.
SELECT province_id, sum(height) as Total_height
FROM patients
GROUP BY province_id
HAVING Total_height >= 7000;

-- 30. Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'
SELECT (MAX(weight) - min(weight)) as Weight_diffrence
FROM patients
WHERE last_name = "Maroni"; 

-- 31. Show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.
SELECT DAY(admission_date) as month_date, count(*) as total_admission
FROM admissions
GROUP BY month_date
ORDER BY total_admission desc;

-- 32. Show all of the patients grouped into weight groups. Show the total amount of patients in each weight group. Order the list by the weight group decending. 
-- e.g. if they weight 100 to 109 they are placed in the 100 weight group, 110-119 = 110 weight group, etc.

SELECT 
(CASE WHEN weight between 100 and 109 then "100"
WHEN weight between 110 and 119 then "110"
WHEN weight between 120 and 129 then "120"
WHEN weight between 130 and 139 then "130"
WHEN weight between 140 and 149 then "140"
WHEN weight between 150 and 159 then "150"
END) as Weight_category, count(*) as total
FROM patients
WHERE weight >= 100
GROUP BY Weight_category
ORDER BY Weight_category desc;

-- 33. Show patient_id, weight, height, isObese from the patients table. Display isObese as a boolean 0 or 1. 
-- Obese is defined as weight(kg)/(height(m). Weight is in units kg. Height is in units cm.
SELECT patient_id, weight, height, 
(CASE WHEN (weight / power ((height/100),2) > 30) THEN 1
ELSE 0 END) as isObese
FROM patients;
-- I used more than 30 BMI treated as obese for all age group. 

-- 34. Show patient_id, first_name, last_name, and attending doctor's specialty. 
-- Show only the patients who has a diagnosis as 'Epilepsy' and the doctor's first name is 'Lisa'. Check patients, admissions, and doctors tables for required information.
SELECT p.patient_id, p.first_name, p.last_name, d.specialty
FROM patients as p 
INNER JOIN admissions as a
ON p.patient_id = a.patient_id
INNER JOIN doctors as d
ON a.doctor_id = d.doctor_id
WHERE a.diagnosis = "Epilepsy" AND d.first_name = "Lisa";
