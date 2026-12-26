Solution-9:
SELECT author_fname as author 
from book_authors as ba 
join book_catalogue as bc 
on ba.ISBN_no=bc.ISBN_no
where bc.title='Java 8 Programming Black Book'