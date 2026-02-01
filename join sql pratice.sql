# inner join 
# lets practice inner . add two tables 
SELECT M.MOVIE_ID , TITLE , BUDGET , REVENUE , CURRENCY , UNIT 
FROM movies M
JOIN financials F  # JOIN MEANS INNER JOIN DEFAULTY 
ON M.movie_id = F.movie_id ;

#LEFT JOIN 
SELECT M.MOVIE_ID , TITLE , BUDGET , CURRENCY , UNIT 
FROM movies M
LEFT JOIN financials F  
ON M.movie_id = F.movie_id ;

#RIGHT JOIN 
SELECT F.MOVIE_ID , TITLE , BUDGET , CURRENCY , UNIT 
FROM movies M
RIGHT JOIN financials F  
ON M.movie_id = F.movie_id ; 


# FULL JOIN IT USE UNION FUNCTION 
SELECT M.MOVIE_ID , TITLE , BUDGET , CURRENCY , UNIT 
FROM movies M
LEFT JOIN financials F  
ON M.movie_id = F.movie_id 
UNION 
SELECT F.MOVIE_ID , TITLE , BUDGET , CURRENCY , UNIT 
FROM movies M
RIGHT JOIN financials F  
ON M.movie_id = F.movie_id ;

# USING FUNCTION IS USE FOR CONNECT TWO ID OR ANY COLUMNS 
SELECT M.MOVIE_ID , TITLE , BUDGET , CURRENCY , UNIT 
FROM movies M
LEFT JOIN financials F  
USING(MOVIE_ID) ; 

# 1. Show all the movies with their language names 
SELECT 
 M.LANGUAGE_ID , TITLE , NAME 
 FROM MOVIES M 
 JOIN languages L 
 USING (LANGUAGE_ID) ;
 
 # 2. Show all Telugu movie names (assuming you don't know the language id for Telugu)
 SELECT 
 M.LANGUAGE_ID , TITLE , NAME 
 FROM MOVIES M 
 JOIN languages L 
 USING (LANGUAGE_ID) where name = "Telugu"  ;

# 3. Show the language and number of movies released in that language
select m.language_id ,  name , count(name)
 FROM MOVIES M 
 JOIN languages L 
 USING (LANGUAGE_ID) 
 group by name ; 


