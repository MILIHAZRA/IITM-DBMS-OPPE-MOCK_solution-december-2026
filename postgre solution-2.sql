postgre solution-2:
import sys
import os 
import psycopg2 

file=open("date.txt","r")
date=file.read().split()[0]

connection=None
try:
    connection=psycopg2.connect(
        database=sys.argv[1],
        user=os.environ.get('PGUSER'),
        password=os.environ.get('PGPASSWORD'),
        host=os.environ.get('PGHOST'),
        port=os.environ.get('PGPORT'))
        
    cursor=connection.cursor()
    query="""select r.name from referees as r where referee_id=(select mr.referee from match_referees as mr join matches as m on mr.match_num=m.match_num where TO_CHAR(m.match_date,'yyyy-mm-dd')= %s
    )"""
    
    cursor.execute(query,(date,))
    
    result=cursor.fetchall()
    for res in result:
        parts=res[0].split()
        last=parts[-1]
        first=parts[0][0]+"."
        middle=" ".join(p[0]+"." for p in parts[1:-1])
        
        output=f"{last} {first}"
        if middle:
            output+=" "+middle
        print(output)
        
except (Exception,psycopg2.DatabaseError) as error:
    print(error)
finally:
    if connection is not None:
        connection.close()