Solution-7:
SELECT p.name as player_name,t.name as team_name,t.team_id,m.name as manager_name,m.dob as manager_dob
FROM players AS p 
join teams AS t 
on p.team_id=t.team_id
join managers as m 
on t.team_id=m.team_id
WHERE p.jersey_no=49