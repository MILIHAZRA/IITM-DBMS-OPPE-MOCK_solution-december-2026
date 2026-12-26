Solution-4:
SELECT t.name as guest_team_names
FROM matches as m 
join teams as t 
on t.team_id=m.guest_team_id
WHERE match_date ='2020-05-21'
