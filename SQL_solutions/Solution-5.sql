Solution-5:
ELECT p.name as youngest_player,p.dob
 FROM players as p 
 join teams as t 
 on t.team_id=p.team_id
 where t.name='Thunder'
 ORDER BY p.dob desc
 limit 1