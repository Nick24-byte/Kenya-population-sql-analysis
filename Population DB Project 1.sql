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
INSERT INTO county_population (county_id, census_year, male, female, Intersex,  total_population, household)
VALUES
(1, 2019, 610257, 598046, 30, 378422, 1208333),
(2, 2019, 425121, 441681, 18, 173176, 866820),
(3, 2019, 704089, 749673, 25, 298472, 1453787),
(22, 2019, 1187146, 1230454, 135, 795241, 2417735),
(47, 2019, 2192452, 2204376, 254, 1506888, 4397073)

select * from county_population
-- create ALIAS calculatedtotalpopulation and see whether it matches total population column 
select county_id, male, female, intersex, (male + female + intersex) as calculatedtotalpop, total_population from county_population

--use update clause to change county 47 intersex population from 254 to 245
update county_population
set Intersex=245
where county_id=47 AND census_year= 2019
--Lesson 5 : Sorting and Summarizing 
-- Order By 

select county_id, total_population 
from county_population
order by total_population desc
--asc is from the smallest to the largest
--desc is from the largest to the smallest 

--AGGREGATE FUNCTIONS 
select * from county_population
select count (*) from county_population -- this counts the number of rows 
select count (household) from county_population-- this skips rows with nulls

select county_id, total_population
from county_population
order by total_population

select sum(female) as totalfemale from county_population

select AVG(household) from county_population

select count(*) from county_population

select count (household) from county_population

-- Lesson 6: JOIN, Connecting my Tables 
select county.County_name, county_population.total_population
from COUNTY -- this is the first table 
inner join county_population -- this is the second table 
on county.County_ID=county_population.county_id --this is the matching rule 

--Homework2: Show the county name and number of households for counties with more than 300,000 households.
select county.county_name, county_population.household 
from county
inner join county_population
on county.County_ID= county_population.county_id
where household>300000
order by household desc
SELECT county.County_name, county_population.total_population
from COUNTY
left join county_population
on county.County_ID=county_population.county_id
where total_population is Null

-- plus join summaries: The objective is to find the total population of all counties in the Coast Province 
select sum (county_population.total_population) as coastal_total
from county
inner join county_population
on county.County_ID=county_population.county_id
where Province='Coast'

--find the average number of households for counties whose total population is over 1,200,000
select * from county_population
select * from COUNTY

select avg(household) as average_number_County from county_population 
where total_population>1200000

--showing the most populated county's name using TOP 1 and order by 
select TOP 1 county_population.total_population, county.County_name -- TOP is a limiter for rows. TOP 1 selects the top row
FROM county_population
inner join county
on county_population.county_id= county.County_ID
order by total_population desc -- order from the largest to smallest, allowing us to get the most populated county's name using TOP limiter

--Adding a New Table 'province' and their capitals 

create table province (
province_name nvarchar (50) primary key,
capital nvarchar (50)
)

insert into province (province_name, capital) values
('Coast', 'Mombasa'),
('Central', 'Nyeri'),
('Eastern', 'Embu'),
('Nyanza', 'Kisumu'),
('Nairobi', 'Nairobi'),
('Rift Valley', 'Nakuru')

select * from province
-- show each county's name, province and the province's capital
select county.County_name, county.Province, province.capital
from COUNTY
inner join province 
on county.Province= province.province_name

--Show each county's name, province, capital and total population.
select county.County_name, county.Province, province.capital, county_population.total_population
from county
inner join province -- this joins the county table to the province table
on county.province= province.province_name
inner join county_population -- this joins the formed table to the county-population table 
on county.County_ID= county_population.county_id

--Find which provinces have no counties in your county table.
select county.County_name, province.province_name
from province
left join county-- this keeps all rows from the left table matched or not and is used to keep everything from the main table. 
on county.Province=province.province_name
where county.County_ID is null
