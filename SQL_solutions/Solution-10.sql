Solution-10:
SELECT department_code,count(*) as number_of_students
FROM students
where dob>'2003-02-09'
group by department_code