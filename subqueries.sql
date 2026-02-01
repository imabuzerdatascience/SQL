# complex Quesries 
# sub queries 

select * from movies ;

# print a movie with highest Imdb_rating ? 
select * from movies 
order by imdb_rating desc 
limit 1  ;

select * from movies 
order by imdb_rating 
limit 5 ;  

# subquery 
# return a single value 
select * from movies 
where imdb_rating = (select max(imdb_rating) from movies )  ;

select * from movies 
where imdb_rating = (select min(imdb_rating) from movies ) ;  

# return a list 
# print min and max at a once 
select * from movies 
where imdb_rating in (
(select min(imdb_rating) from movies ) ,
(select min(imdb_rating) from movies )) ; 