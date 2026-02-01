CREATE DATABASE  instagram ; 

USE instagram ; 

CREATE TABLE `user` (
id INT primary key , 
AGE INT ,
name varchar(50) not null , 
email varchar(50) unique , 
followers int default(313) , 
following int   , 
constraint age_check check (age >=14) 
); 

INSERT INTO user 
(id , name , email , followers , following )
values 
( 1 , "Abuzer khan" , "abuzerk41@gmail.com" , 222 , 345 ) ,
( 2 , "danish khan" , "danish41@gmail.com " , 252 , 335 ) ,
( 3 , "bakar khan" , "bhai1@gmail.com " , 28 , 315 ) ,
( 4 , "umair khan" , "bholu@gmail.com " , 262 , 345 ) ,
( 5 , "babu khan" , "bakar@gmail.com " , 282 , 575 ) ,
( 6 , "lal khan" , "yahho1@gmail.com " , 922 , 645 ) ; 


-- post table -- 
CREATE TABLE `post` (
id int Primary key , 
content varchar(100) not null , 
user_id int , 

foreign key (user_id) REFERENCES user(id)  

);

INSERT INTO post (id, content, user_id)
VALUES 
(1, 'Yeh meri pehli post hai!', 1),
(2, 'Aaj mausam bada suhana hai', 2),
(3, 'Kya coding seekhna mushkil hai?', 3),
(4, 'Data Science is amazing!', 1),
(5, 'Follow me for tech tips', 4);


select distinct followers  from user ; 
SELECT * FROM user ; 
SELECT * FROM POST 

