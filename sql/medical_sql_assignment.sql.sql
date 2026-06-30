-- ===================================================
-- Medical SQL Assignment
-- Author: Shivba Patil
-- Database: project_medical_data_history
-- ===================================================



USE project_medical_data_history;

show tables;

describe patients;

#Question 1:-Show first_name, last_name, and gender of patients whose gender is 'M'.
select first_name, last_name, gender
from patients
where gender= 'M' ;

#question 2:-Show first name and last name of patients who do not have allergies.
SELECT DISTINCT allergies
FROM patients;# we have write this query to see how data of patient have been stored of the patient who dont have allergies

select first_name, last_name
from patients
where allergies is null;

#question 3:- Show first_name of patients that start with the letter 'C'.
select first_name
from patients
where first_name like 'c%';

#question 4:- Show first_name and last_name of patients that weigh within the range of 100 to 120 (inclusive).
select first_name, last_name
from patients
where weight >= 100 and weight <= 120;

#question 5:-Update the patients table for the allergies column. If the patient's allergies is NULL then replace it with 'NKA'.
select *
from patients
where allergies is null; #we have wwrite this bcz we want to perform on this

update patients
set allergies = 'NKA'
where allergies is null;#cannot run this query as permission is not allowed

#question 6:- Show first name and last name concatenated into one column to show their full name.
select concat(first_name," ",last_name) as full_name
from patients;

#question 7:- Show first_name, last_name, and the full province name of each patient.
SELECT patients.first_name,
       patients.last_name,
       province_names.province_name# are the columns where we want to do operatuon 
FROM patients
INNER JOIN province_names# the table we want to add
ON patients.province_id = province_names.province_id;#the common id used to merge the table
 
 #question 8:- Show how many patients have a birth_date with 2010 as the birth year
 SELECT COUNT(*)
FROM patients
#WHERE birth_date LIKE '2010%';#55 patient have 
WHERE YEAR(birth_date) = 2010; #solve in 2 ways most satisfying


#question 9 :- Show the first_name, last_name, and the height of the patient with the greatest height.
select max(height)
from patients ;#we got to the what is max height using max funtion

select first_name, last_name , height
from patients
where height = 226;#here  after knowing maximum height we have known its name

#question 10 :- Show all columns for patients who have one of the following patient_ids: 1, 45, 534, 879, 1000
select *
from patients
where patient_id in (1, 45, 534, 879, 1000);

#question 11 :- Show the total number of admissions
select count(*)
from admissions;

#question 12 :- Show all the columns from admissions where the patient was admitted and discharged on the same day.
select *
from admissions
where admission_date = discharge_date;

#question 13 :- Show the total number of admissions for patient_id 579.
select count(*)
from admissions 
where patient_id = 579;

#question 14 :- Based on the cities that our patients live in, show unique cities that are in province_id 'NS
SELECT DISTINCT city
FROM patients
WHERE province_id = 'NS';

#question 15 :- Write a query to find the first_name, last_name and birth_date of patients who have height more than 160 and weight more than 70
select first_name, last_name , birth_date 
from patients 
where height > 160 and weight > 70;

#question 16 :- Show unique birth years from patients and order them by ascending.
select distinct year(birth_date)
from patients
order by year(birth_date) asc;

#question 17 :- Show unique first names from the patients table which only occur once in the list.
select first_name
from patients
group by first_name
having count(*) = 1; #in question they have asked the value which is repeated just one time only

#question 18 :- Show patient_id and first_name from patients where their first_name starts and ends with 's' and is at least 6 characters long.
select patient_id, first_name 
from patients
where first_name  like 's%s'
and length(first_name) >= 6;

#question 19 :- Show patient_id, first_name, last_name from patients whose diagnosis is 'Dementia'. Primary diagnosis is stored in the admissions table.
select patients.patient_id,
	   patients.first_name,
       patients.last_name
from patients
inner join admissions
on patients.patient_id = admissions.patient_id
where admissions.diagnosis = 'Dementia';

#question 20 :- Display every patient's first_name. Order the list by the length of each name and then alphabetically.
select first_name
from patients
order by length(first_name), first_name asc;

#question 21 :- Show the total number of male patients and the total number of female patients in the patients table. Display the two results in the same row.
select
sum(case when gender = 'm' then 1 else 0 end) as male_patients,
sum(case when gender = 'f' then 1 else 0 end) as female_patients #this all is in select only but for sae row and multiple condition they are written in this eay
from patients;

#question 22 :- duplicate as question 21
select 
sum(case when gender ='m' then 1 else 0 end) as male_patients,
sum(case when gender = 'f' then 1 else 0 end) as female_patients
from patients;

#question 23 :- Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
SELECT patient_id,
       diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING COUNT(*) > 1;

#question 24 :- Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
SELECT city,
       COUNT(*) AS total_patients
from  patients
group by city
order by  total_patients DESC,
         city ASC;
         
#question 25 :- Show first_name, last_name and role of every person that is either patient or doctor. The roles are either "Patient" or "Doctor".
SELECT first_name,
       last_name,
       'Patient' AS role
FROM patients

UNION ALL

SELECT first_name,
       last_name,
       'Doctor' AS role
FROM doctors;

#question 26 :- Show all allergies ordered by popularity. Remove NULL values from the query.
select allergies,COUNT(*) AS total_patients
from patients
where allergies IS NOT NULL
group by allergies
order by total_patients DESC;

#question 27 :- Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.
select first_name, last_name, birth_date
from patient 
where birth_date between  '1970-01-01' and '1979-12-31'#decade is of 10 years
order by birth_date asc;

#question 28 :- We want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. 
#Separate the last_name and first_name with a comma. Order the list by the first_name in descending order.
select CONCAT(upper(last_name),',',lower(first_name)) as full_name
from patients
order by first_name desc;

#question 29 :- Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.
select province_id,
SUM(height) as Total_height
from patients
group by province_id
having sum(height) >= 7000;

#question 30 :- Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'.
select max(weight) - min(weight) as weight_difference
from patients
where last_name = 'maroni';

#question 31 :- Show all of the days of the month (1–31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.
select day(admission_date) AS day_of_month,
       COUNT(*) AS total_admissions
FROM admissions
group by day(admission_date)
order by total_admissions DESC;

#question 32 :- Show all of the patients grouped into weight groups. Show the total number of patients in each weight group. Order the list by the weight group descending.
select floor(weight / 10) * 10 AS weight_group,
       COUNT(*) AS total_patients
from patients
group by  FLOOR(weight / 10) * 10
order by  weight_group desc;

#question 33 :- Show patient_id, weight, height, isObese from the patients table. Display isObese as a boolean (0 or 1). Obese is defined as:
SELECT
    patient_id,
    weight,
    height,
    CASE
        WHEN weight / POWER(height / 100, 2) >= 30 THEN 1
        ELSE 0
    END AS isObese
FROM patients;# didnt got this question


-- Question 34:
-- Show the patient's full name, diagnosis, and the attending doctor's first and last name.
-- Order the result by admission date (latest admission first).

SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    a.diagnosis,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name
FROM admissions a
INNER JOIN patients p
    ON a.patient_id = p.patient_id
INNER JOIN doctors d
    ON a.attending_doctor_id = d.doctor_id
ORDER BY a.admission_date DESC;



-- Question 35:
-- For each patient, create a temporary password using:
-- patient_id + first 3 letters of last_name (lowercase)
-- + birth year.

SELECT
    patient_id,
    CONCAT(
        patient_id,
        LOWER(LEFT(last_name, 3)),
        YEAR(birth_date)
    ) AS temporary_password
FROM patients;