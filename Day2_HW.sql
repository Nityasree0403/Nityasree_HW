Q1: Count how many students passed the exam.
  Sol: 
select
count (student_name) as students_passed
from
day_1_exam
where result_status= 'Pass'
-------------------------------------------------------------------------------------------------
Q2: Find the average score of all students who failed.
  sol: 
select
round(avg(total_score),2) as avg_of_failed_students
from
day_1_exam
where result_status= 'Fail'
--------------------------------------------------------------------------------------------------
Q3: Get the highest score among all students.  
  sol:
select
max(total_score) as Highest_Score
from
day_1_exam

----------------------------------------------------------------------------------------------------
Q4: Get the lowest score among passed students.
  sol:
 select
min (total_score) as lowest_score
from
day_1_exam
where result_status= 'Pass'

------------------------------------------------------------------------------------------------------
Q5: Sum the total marks of all students who scored above 40.
   sol:
select
SUM (total_score) as lowest_score
from
day_1_exam
where total_score>40

------------------------------------------------------------------------------------------------------
Q6: Count students by result status for those who scored 35 or more.
  sol:
select
result_status,
count (result_status) as COUNT_OF_STUDENTS
from 
day_1_exam
where total_score>= 35
group by result_status

--------------------------------------------------------------------------------------------------------
Q7: Find average score grouped by result status for students with scores between 30 and 40.
  Sol:
select
result_status,
count(result_status)
from
day_1_exam
where total_score between 30 and 40
group by result_status

-------------------------------------------------------------------------------------------------------
Q8: Get maximum and minimum scores grouped by result status for students who scored less than 35.
  sol:
select
result_status,
max(total_score) as highest_score,
min(total_score) as lowest_score
from
day_1_exam
where total_score< 35
group by result_status

------------------------------------------------------------------------------------------------------------
Q9: Count students grouped by result status for those whose names start with 'A'.
  sol:
select
result_status
count(student_name) as count_of_a_name
from
day_1_exam
where student_name like 'A%'
GROUP BY result_status

-------------------------------------------------------------------------------------------------------------
Q10: Sum total scores grouped by result status for students who scored exactly 35, 40, or 45.
  sol:
select 
sum(total_score) as sum_35_40_45
from
day_1_exam
where total_score= 35 or total_score= 40 or total_score= 45
group by result_status

--------------------------------------------------------------------------------------------------------------
Q11: Count students by each score value, ordered by score descending.
   sol:
select
total_score,
count(total_score) as COUNT_OF_EACH_SCORE
from
day_1_exam
group by total_score
order  by total_score desc

-------------------------------------------------------------------------------------------------------------
Q12: Show average score for each result status, ordered by average score.
  sol:
select
result_status
round(avg(total_score),2) as average
from
day_1_exam
group by 1
order by avg(total_score)

-------------------------------------------------------------------------------------------------------------------
Q13: Count how many students got each score, only for scores above 30, ordered by frequency.
  sol:
select
total_score,
count(total_score) as count_of_each_score
from
day_1_exam
where total_score> 30
group by total_score
order by total_score

--------------------------------------------------------------------------------------------------------------------
Q14: Get total marks sum for each result status, ordered by sum.
  sol:
select
result_status,
sum(total_score) as sum_of_score
from 
day_1_exam
group by result_status
order by sum(total_score)

-----------------------------------------------------------------------------------------------------------------------
Q15: Find minimum score for each result status, ordered by min score.
  sol:
select
result_status,
min(total_score) as lowest_score
from
day_1_exam
group by 1
order by min(total_score)

-------------------------------------------------------------------------------------------------------------------------
Q16: For passed students only, show count, average, max and min scores grouped by whether score is above 40.
 sol:
select
total_score,
count(total_score) as count_of_each_score
round(avg(total_score),2) as average,
max(total_score) as highest_score,
min(total_score) as lowest_score
from
day_1_exam
where total_score>40 and result_status= 'Pass'
group by total_score

------------------------------------------------------------------------------------------------------------------------------
Q17: Count and average score for each result status, only for scores not equal to 35.
 sol:
select
result_status,
count(total_score) as count_of_each_score,
round(avg(total_score),2) as average
from
day_1_exam
where NOT total_score= 35
group by result_status

------------------------------------------------------------------------------------------------------------------------------
Q.18
-------------------------------------------------------------------------------------------------------------------------------
Q19: For each result status, show count of students with scores greater than 30 and less than 40.
 Sol:
select
result_status,
count(total_score) as count_of_each_score
from
day_1_exam
where total_score> 30 AND total_score< 40
group by result_status

-------------------------------------------------------------------------------------------------------------------------------
Q.20
--------------------------------------------------------------------------------------------------------------------------------
