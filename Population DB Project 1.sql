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

--CREATING COUNTY AND COUNTY_POPULATION 

--creating the counties table  
create table COUNTY (
County_ID int PRIMARY KEY, 
County_name VARCHAR (50) NOT NULL, 
Province VARCHAR (50),
area_sq_km DECIMAL (10,2)
)

--inserting data into county table

INSERT INTO COUNTY(County_ID, County_name, Province) VALUES
(1, 'Mombasa', 'Coast'),
(2, 'Kisumu', 'Nyanza'),
(3, 'Machakos', 'Eastern'),
(22, 'Kiambu', 'Central'),
(47, 'Nairobi', 'Nairobi')

--creating county population table 
create table county_population (
record_id INT IDENTITY (1,1) PRIMARY KEY,
county_id INT NOT NULL FOREIGN KEY REFERENCES COUNTY (County_Id), -- links the county_population table to the county table. 
census_year INT NOT NULL, -- not null means this column should not have empties
male INT, 
female INT, 
Intersex INT, 
total_population INT, 
household INT
)

select * from COUNTY
select * from COUNTY
where area_sq_km = NULL -- this returns nothing = NULL means unknown so SQL has nothing to return

SELECT * from COUNTY
where area_sq_km IS NULL -- this returns all five counties. This asks if this value is missing
