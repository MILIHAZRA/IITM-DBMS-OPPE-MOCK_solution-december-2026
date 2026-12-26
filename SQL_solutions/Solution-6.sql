Solution-6:
SELECT i.name
FROM instructor as i 
join department as d 
on d.dept_name=i.dept_name
WHERE d.building in ('Taylor','Main','Lambeau')