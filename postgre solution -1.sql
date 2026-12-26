postgre solution -1:
import sys
import os 
import psycopg2

connection=None

try:
    file=open('number.txt','r')
    x=int(file.read())
    file.close
    l=2000+4*x+4
    connection=psycopg2.connect(
        database=sys.argv[1],
        user=os.environ.get('PGUSER'),
        password=os.environ.get('PGPASSWORD'),
        host=os.environ.get('PGHOST'),
        port=os.environ.get('PGPORT'))
        
    cursor=connection.cursor()
    query=f"""SELECT ISBN_no FROM book_catalogue WHERE year={l}"""
    
    cursor.execute(query)
    
    result=cursor.fetchall()
    for res in result:
        print(res[0])
    cursor.close()
except Exception as error:
    print(error)
finally:
    if connection is not None:
        connection.close()S