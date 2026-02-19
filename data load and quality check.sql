create database Students;

use Students;


Create table student_mental_health (
    name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    education_level VARCHAR(50),
    screen_time FLOAT,
    sleep_duration FLOAT,
    physical_activity FLOAT,
    stress_level VARCHAR(10),
    exam_anxiety VARCHAR(5),
    academic_performance VARCHAR(10)
);


Bulk insert student_mental_health
From 'C:\Users\hp\Downloads\Student Mental Health Analysis During Online Learning.csv'
With (
    Firstrow = 2,               
    Fieldterminator = ',',      
    Rowterminator = '\n',
    Tablock
);

-- DATA CHECK
select * from student_mental_health

select count(*) as total_rows
from student_mental_health;

-- Null Check
Select
    sum(case when name IS NULL then 1 else 0 end) AS name_nulls,
    sum(case when gender IS NULL then 1 else 0 end) AS gender_nulls,
    sum(case when age IS NULL then 1 else 0 end) AS age_nulls,
    sum(case when screen_time IS NULL then 1 else 0 end) AS screen_nulls,
    sum(case when sleep_duration IS NULL then 1 else 0 end) AS sleep_nulls,
    sum(case when stress_level IS NULL then 1 else 0 end) AS stress_nulls
from student_mental_health;


-- Duplicate record
SELECT
    name,
    gender,
    age,
    education_level,
    screen_time,
    sleep_duration,
    physical_activity,
    stress_level,
    exam_anxiety,
    academic_performance,
    COUNT(*) AS cnt
FROM student_mental_health
GROUP BY
    name,
    gender,
    age,
    education_level,
    screen_time,
    sleep_duration,
    physical_activity,
    stress_level,
    exam_anxiety,
    academic_performance
HAVING COUNT(*) > 1;

-- CATEGORICAL VALUE VALIDATION

-- Stress level
select distinct stress_level
from student_mental_health;

-- Exam Anxiety
Select distinct exam_anxiety
from student_mental_health;

-- Academic performance
Select distinct academic_performance
FROM student_mental_health;


-- RANGE AND OUTLIER CHECK 

-- age range
select 
    min(age),
    max(age)
from student_mental_health;

-- screen time
select 
    min(screen_time),
    max(screen_time)
from student_mental_health;

-- sleep duration
Select 
    min(sleep_duration),
    max(sleep_duration)
From student_mental_health;

-- LOGICAL CONSISTENCY CHECK

-- high stress but very high sleep
SELECT *
FROM student_mental_health
WHERE stress_level = 'High'
  AND sleep_duration >= 9;


