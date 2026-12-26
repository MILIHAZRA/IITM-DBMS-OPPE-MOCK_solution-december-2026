Solution-12:
SELECT p.name as player_name,p.dob as players_dob,t.name as teams_name ,m.name as managers_name
FROM players AS p 
join teams as t 
on p.team_id=t.team_id
join managers as m 
on t.team_id=m.team_id
WHERE p.jersey_no=59