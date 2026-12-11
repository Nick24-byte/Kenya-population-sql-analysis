-- this creates database population 
create DATABASE population_db 

-- this prompt directs SQL to use the database 
use population_db

-- lets create a table PEOPLE 

CREATE TABLE people (
id INT PRIMARY KEY, -- Using the primary key here shows that each individual has a unique identifier. 
first_name VARCHAR (50), 
last_name VARCHAR (50),
age INT, 
gender VARCHAR (10),
city VARCHAR (50), 
)

-- lets insert some data
insert into people (id, first_name, last_name, age, gender, city) Values 
(01, 'Mark', 'Mumo', 33, 'Male', 'Machakos'),
(02, 'Leah', 'Moraa', 27, 'Female', 'Eldoret'),
(03, 'Ali', 'Mohammed', 40, 'Male', 'Nairobi'),
(04, 'Grace', 'Otieno', 35, 'Female', 'Kisumu'),
(05, 'Juma', 'Kazungu', 50, 'Male', 'Mombasa')

select first_name, city from people

--1. Show the first and last names of everyone who lives in Mombasa
select first_name, last_name from people
where city='Mombasa'

--2. Show everyone who is younger than 30

select id, first_name, last_name, age from people 
where age<30

--Show everyone who is not Female.
select id, first_name, last_name, gender from people 
where gender != 'female'
