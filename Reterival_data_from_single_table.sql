USE moviesdb ; 
SELECT * FROM  movies ; 
SELECT * FROM movies WHERE studio LIKE "%MARVEL STUDIO%" ;
SELECT * FROM movies WHERE title LIKE "doctor%" ; 
SELECT * FROM movies WHERE title LIKE "%thor%" ;
SELECT * FROM movies WHERE INDUSTRY LIKE "%BOLLYWOOD%" ; 

# CHECKING NOT NULL VALUE IN STUDIO 
SELECT *
FROM movies
WHERE studio IS NULL; 

# LETS PLAY WITH DISTINCT CLAUSE 
SELECT DISTINCT title AS unique_title
FROM movies
ORDER BY unique_title;

SELECT DISTINCT industry FROM movies ; 

# Filtering the value 
SELECT * FROM movies WHERE industry="hollywood" ; 
SELECT studio AS marvel_movie FROM MOVIES WHERE studio = "MARVEL STUDIOS" 
ORDER BY marvel_movie  ; 

# Reterival data using numeric query 

# show imdb_rating is greater than 9 
SELECT * FROM MOVIES WHERE IMDB_RATING > 9 ; # IT SHWO THE RESULT ONLY GREATER THAN 9 
SELECT * FROM MOVIES WHERE IMDB_RATING >= 9 ; # IT GIVES EQUAL AND GREATER THAN 9 VALUE 

# WHAT IF NEED IMDB_RATING BETWEEN 5 & 9 
# FIRST WAY 
SELECT * FROM MOVIES WHERE IMDB_RATING >=5 AND IMDB_RATING <=9 
ORDER BY IMDB_RATING DESC ; 

# SIMPLEST WAY 
SELECT * FROM MOVIES WHERE IMDB_RATING BETWEEN 5 AND 9 
ORDER BY IMDB_RATING DESC ; 

SELECT * FROM MOVIES WHERE RELEASE_YEAR BETWEEN 2015 AND 2022 
ORDER BY RELEASE_YEAR DESC ; 

# USED IN OPERATOR 
SELECT * FROM MOVIES WHERE RELEASE_YEAR IN (2008 , 2022) 
ORDER BY RELEASE_YEAR DESC ; 

# CHECKING NULL VALUES IN IMDB_RATING 
SELECT * FROM MOVIES WHERE IMDB_RATING IS NULL ; 
SELECT * FROM MOVIES WHERE RELEASE_YEAR IS NULL ; 

# NOT NULL VALUE 
SELECT * FROM MOVIES WHERE IMDB_RATING IS NOT NULL ; 

# PRINT ALL MOVIES WITH THEIR IMDB_RATING 
SELECT * FROM movies WHERE industry="bollywood" 
ORDER BY imdb_rating desc ; 

SELECT * FROM movies WHERE industry ="hollywood"
ORDER BY imdb_rating desc ; 

# what if ineed only 5 highest rating movies so we used limit function 
select * from movies where industry="bollywood"
order by imdb_rating desc limit 5 ; 

select * from movies where industry = "hollywood"
order by release_year desc limit 6 ; 

# offset clause it helps to skip certain rows and its index start from 0 
select * from movies where industry = "bollywood"
order by imdb_rating desc limit 8  ;  # without off set 

# withoff set 
select * from movies where industry = "bollywood"
order by imdb_rating desc limit 8 offset 2  ; 

# summary analytic ( min , max , avg , groupby ) 

# using max function 
select max(imdb_rating) from movies where industry="hollywood" ;  
select max(imdb_rating) from movies where industry="bollywood" ; 

# using min function 
select min(imdb_rating) from movies where industry="bollywood" ; # 1.9
select min(imdb_rating) from movies where industry="hollywood" ; # 6.8 

# average muction 
select avg(imdb_rating) from movies where industry="bollywood" ; # 7.6822

# make custom function 
select round(avg(imdb_rating) , 2 ) as avg_rating from movies where studio="marvel studios" ;

# using groupby clause 
-- what if i want to print both industry count at a same time
select industry as count , count(*) from movies group by industry  
order by count desc ;  

-- group imdb_rating industry at a same time 
select industry , count(industry) as cnt , avg(imdb_rating) as avg_rate from movies group by industry ; 

--  group by ( min , avg and max ) of industry 
select industry , count(industry) as industry_count ,
max(imdb_rating) as max_value , min(imdb_rating) as min_value , 
avg(imdb_rating) as avg_rating 
from movies group by industry ; 

# having clause is uesd to filter data after the group by 
select release_year , count(*) as movie_count 
from movies group by release_year 
having movie_count > 3 
order by movie_count desc ;  
