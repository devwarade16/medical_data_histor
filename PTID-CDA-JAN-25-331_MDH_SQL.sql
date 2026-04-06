use project_medical_data_history ;

-- 1 Queries
select first_name, last_name, gender 
from patients 
WHERE gender='M';

-- 2 Queries
select first_name, last_name 
from patients 
WHERE allergies is null;

-- 3 Queries
select first_name 
from patients 
WHERE first_name like 'C%';

-- 4 Queries
select first_name, last_name 
from patients 
WHERE weight BETWEEN 100 AND 120;

-- 5 Queries
UPDATE patients
SET allergies = 'NKA'
WHERE allergies IS NULL;

-- 6 Queries
select CONCAT(first_name,'',last_name) as full_name from patients;

-- 7 Queries 
SELECT p.first_name, p.last_name, pr.province_name
FROM patients p
JOIN province_names pr ON p.province_id = pr.province_id;


-- 8 Queries
select count(*) AS patientcount 
from patients 
WHERE year(birth_date)=2010;

-- 9 Queries
select first_name, last_name, height 
from patients 
ORDER BY height DESC LIMIT 1;

-- 10 Queries
select * from patients 
WHERE patient_id IN(1, 45, 534, 879, 1000);

-- 11 Queries
select count(*) AS total_admissions 
from admissions;

-- 12 Queries
select * from admissions 
WHERE admission_date = discharge_date; 

-- 13 Queries
select count(*) AS total_admissions 
from admissions 
WHERE patient_id =579;

-- 14 Queries
select distinct city 
from patients 
WHERE province_id ='NS';

-- 15 Queries
select first_name, last_name, birth_date 
from patients 
Where height >160 AND weight>70;

-- 16 Queries
select distinct year(birth_date) AS birth_year 
from patients 
ORDER BY birth_year ASC;

-- 17 Queries
select first_name 
from patients 
GROUP BY first_name HAVING count(first_name)=1;

-- 18 Queries 
select patient_id, first_name 
from patients 
WHERE first_name LIKE 's%' 
AND first_name LIKE '%s' 
AND length(first_name)>= 6;

-- 19 Queries
select p.patient_id, p.first_name, p.last_name 
from patients p 
join admissions a ON p.patient_id = a.patient_id 
WHERE a.diagnosis = 'Dementia';

-- 20 Queries
select first_name 
from patients 
ORDER BY length(first_name), first_name;

-- 21 Queries
select sum(case when gender = 'M' THEN 1 else 0 END) AS male_patients,
 sum(case when gender = 'F' THEN 1 else 0 END) AS female_patients 
 from patients;

-- 22 Queries
select count(case when gender = 'M' THEN 1 END) AS male_patients,
 count(case when gender = 'F' THEN 1 END) AS female_patients 
 from patients;

-- 23 Queries
select patient_id, diagnosis 
from admissions 
GROUP BY patient_id, diagnosis HAVING count(*) > 1;

-- 24 Queries
select city, count(*) AS total_patients 
from patients 
GROUP BY city 
ORDER BY total_patients DESC, city ASC;

-- 25 Queries
select first_name, last_name, 'Patient' AS role from patients 
UNION 
select first_name, last_name, 'Doctor' AS role from doctors; 

-- 26 Queries
select allergies, count(*) AS frequency 
from patients 
WHERE allergies IS NOT NULL
GROUP BY allergies 
ORDER BY frequency DESC;

-- 27 Queries
select first_name, last_name, birth_date 
from patients 
WHERE year(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC; 

-- 28 Queries
select CONCAT(upper(last_name),',', lower(first_name)) AS full_name 
from patients
ORDER BY lower(first_name)DESC;

-- 29 Queries
select province_id, sum(height) AS total_height 
from patients 
GROUP BY province_id HAVING sum(height) >= 7000;

-- 30 Queries
select max(weight)- min(weight) AS weight_diffrence 
from patients 
WHERE last_name = 'Maroni';

-- 31 Queries
select day(admission_date) AS dayofmonth, count(*) AS total_admission 
from admissions 
GROUP BY day(admission_date) 
ORDER BY total_admission DESC;
 
-- 32 Queries
select concat(floor(weight/10)*10,'-', floor(weight/10)*10+9) AS weight_group, count(*) AS total_patients
from patients 
GROUP BY weight_group 
ORDER BY weight_group DESC;

-- 33 Queries
select patient_id, weight, height, CASE 
WHEN (weight / (power(height / 100,2))) >= 30 THEN 1
else 0 END AS isObese 
from patients;

-- 34 Queries 
SELECT p.patient_id, p.first_name, p.last_name, d.Specialty
FROM patients p
JOIN admissions a ON p.patient_id = a.patient_id
JOIN doctors d ON doctor_id = d.doctor_id
WHERE a.diagnosis = 'Epilepsy'
  AND d.first_name = 'Lisa';


-- 35 Queries
select p.patient_id, concat(p.patient_id, length(p.last_name),year(p.birth_date)) AS temp_password
from patients p 
JOIN admissions a ON p.patient_id = a.patient_id;


