use moviesdb ; 
SELECT * FROM movies ; 
#pratice question 
-- 1. Print all movie titles and release year for all Marvel Studios movies.
Select title , release_year FROM MOVIES WHERE STUDIO ="Marvel Studios" ; 
-- 2. Print all movies that have Avenger in their name
SELECT *  FROM MOVIES WHERE TITLE LIKE "%AVENGER%" ; 
-- 3. Print the year when the movie "The Godfather" was released.
SELECT RELEASE_YEAR FROM MOVIES WHERE TITLE="THE GODFATHER" ; 
-- 4. Print all distinct movie studios in the Bollywood industry.
SELECT DISTINCT STUDIO FROM MOVIES WHERE INDUSTRY = "BOLLYWOOD" ; 

-- Exercise - Retrieve Data Using Numeric Query (BETWEEN, IN, ORDER BY, LIMIT, OFFSET)
-- 1. Print all movies in the order of their release year (latest first)
SELECT * FROM MOVIES 
ORDER BY RELEASE_YEAR DESC ; 
-- 2. All movies released in the year 2022
SELECT * FROM MOVIES WHERE RELEASE_YEAR >= 2022 ; 
-- 3. Now all the movies released after 2020 
SELECT * FROM MOVIES WHERE RELEASE_YEAR > 2020 
ORDER BY RELEASE_YEAR DESC ; 
-- 4. All movies after the year 2020 that have more than 8 rating 
SELECT * FROM MOVIES WHERE release_year > 2020 AND imdb_rating > 8 ; 
-- 5. Select all movies that are by either Marvel Studios or Hombale Films
select * from movies where studio = "Hombale Films" or studio = "marvel studios" ; 
select * from movies where studio in ( "Hombale Films" , "marvel studios" ) ; 
-- 6. Select all THOR movies by their release year
select * from movies where title like "%thor%" 
order by release_year desc ; 

select title , release_year from movies where title like "%thor%" 
order by release_year desc ; 
-- 7. Select all movies that are not from Marvel Studios
select * from movies where studio !="Marvel Studios" ; 
