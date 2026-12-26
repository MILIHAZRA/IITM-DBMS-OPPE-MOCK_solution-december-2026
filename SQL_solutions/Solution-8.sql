Solution-8:
select f.faculty_fname as first_name,f.faculty_lname as last_name 
from faculty as f 
join members as m 
on f.id=m.id 
join book_issue as b 
on b.member_no=m.member_no 
WHERE b.doi>='2021-07-01' and b.doi<'2021-07-31'