use Students

--========================================
-- DATA INSIGHT
--=========================================

-- 1.hight stress level show higher avg screen on time than mid or low

select 
	stress_level,
	count(*) as total_student,
	Round(avg(screen_time),2) as avg_screen_time
from student_mental_health
Group by stress_level
Order by Round(avg(screen_time),2) desc;



-- 2. strees has inverse impact on sleep

select 
	stress_level,
	count(*) as total_student,
	Round(avg(sleep_duration),2) as avg_sleep_duration
from student_mental_health
Group by stress_level
Order by Round(avg(sleep_duration),2)desc;

--3. Physical Activity Acts as a Stress reliever

select 
	stress_level,
	count(*) as total_student,
	Round(avg(physical_activity),2) as avg_physical_act
from student_mental_health
Group by stress_level
Order by Round(avg(physical_activity),2) desc;

-- 4. High Screen Time and Poor Sleep = Highest Stress Concentration

Select 
	count(*) as high_stress_student
from student_mental_health
where stress_level = 'High'
	and screen_time > 7 
	and sleep_duration < 6;

-- 5. Exam Anxiety is more in student with high stress level

select
	stress_level,
	exam_anxiety,
	count(*) as total_std
from student_mental_health
Group by stress_level, exam_anxiety
Order by stress_level;


-- 6. More Decline in accademic performance of student with medium stress level

select
    stress_level,
    academic_performance,
    count(*) as students
from student_mental_health
group by stress_level, academic_performance
order by stress_level;

-- 7.Students with declined performance have worse lifestyle patterns

select
    academic_performance,
    round(avg(screen_time),2) as avg_screen,
    round(avg(sleep_duration),2) as avg_sleep,
    round(avg(physical_activity),2) as avg_activity
from student_mental_health
group by academic_performance;


-- 8. Adequate sleep reduce the negative effect of high screen time
SELECT
    CASE
        WHEN sleep_duration < 6 THEN 'Poor Sleep'
        WHEN sleep_duration BETWEEN 6 AND 8 THEN 'Healthy Sleep'
        ELSE 'Long Sleep'
    END AS sleep_category,
    ROUND(AVG(screen_time),2) AS avg_screen,
    COUNT(*) AS students
FROM student_mental_health
WHERE screen_time > 6
GROUP BY
    CASE
        WHEN sleep_duration < 6 THEN 'Poor Sleep'
        WHEN sleep_duration BETWEEN 6 AND 8 THEN 'Healthy Sleep'
        ELSE 'Long Sleep'
    END;


--9. Physical activity reduces stress even among high screen-time student
select
    stress_level,
    round(avg(physical_activity),2) as avg_activity
from student_mental_health
where screen_time > 7
group by stress_level;


--10.College students show higher stress than school students

select
    education_level,
    round(avg(screen_time),2) as avg_screen,
    round(avg(sleep_duration),2) as avg_sleep
from student_mental_health
group by education_level;


--11. High stress + exam anxiety drives academic decline

select 
    count(*) as high_risk_student
from student_mental_health
where stress_level = 'High'
    and exam_anxiety = 'Yes'
    and academic_performance = 'Decline';


-- 12. Gender differences in exam anxiety within stress groups
select 
    stress_level,
    gender,
    count(*) as student
from student_mental_health
group by stress_level, gender
order by stress_level , gender;

-- 13. Stress slightly increases with age

select
    age,
    count(*) AS students,
    round(avg(screen_time),2) as avg_screen
from student_mental_health
group by age
order by age;

--14.Balanced lifestyle correlates with improved academic performance

select academic_performance,
    count(*) as students
from student_mental_health
where screen_time between 4 and 7 
  and sleep_duration between 6 and 8 
  and physical_activity >= 3
group by academic_performance;


--15. Small lifestyle improvements can reduce high-stress population

select
    count(*) as potential_reduction_group
from student_mental_health
where stress_level = 'High'
  and (screen_time <= 7 or sleep_duration >= 6);










