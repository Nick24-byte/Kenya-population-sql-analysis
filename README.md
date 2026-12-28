# Kenya-population-sql-analysis 
This is a project about analysing Kenya's population using 2019 census information. I built a table, 'People', and inserted columns showing ID, first name, last name, age, gender, and city. 

<img width="897" height="547" alt="image" src="https://github.com/user-attachments/assets/d167b7ca-cdf4-428f-a453-a72159b64d2e" />

Using the WHERE clause, I was able to filter age less than 30, who was from Mombasa, and who were not females. 

<img width="578" height="386" alt="image" src="https://github.com/user-attachments/assets/9b01b012-dbad-4610-a207-2566b1dd30a1" />
<img width="587" height="406" alt="image" src="https://github.com/user-attachments/assets/4661dcdc-a838-4bb7-a97a-4687c7365351" />
<img width="577" height="451" alt="image" src="https://github.com/user-attachments/assets/03898916-e16a-4bd5-9192-fd206ebddf77" />

Added new tables showing county and population. I added a foreign key to the county_population table to link it to the County table. 
<img width="693" height="526" alt="image" src="https://github.com/user-attachments/assets/649ecfcd-b41d-4417-9134-60e7560f3100" />

Added a table showing the county_population with the columns county_id, census_year, male, female, Intersex,  total_population, household
<img width="969" height="210" alt="image" src="https://github.com/user-attachments/assets/3159c15a-909c-421f-b3b8-1f6b43d84bcb" />
Then, inserted data into the table using 2019 census information for five counties. 
<img width="1092" height="438" alt="image" src="https://github.com/user-attachments/assets/487482fc-30f9-4e2a-82c0-08d1cf6ff917" />
To ensure the accuracy of my totals, I created an alias, calculatedtotalpop, to determine if the total_population column was accurate, but I found out there was an error in filling in the intersex population for county 47, where intersex was filled in as 254 instead of 245. 
<img width="899" height="543" alt="image" src="https://github.com/user-attachments/assets/484b38dd-8ccb-4222-b793-5af21f3aa95b" />
i used the UPDATE command to change the intersex population for county 47 to 245. 
<img width="902" height="565" alt="image" src="https://github.com/user-attachments/assets/57aa20f6-d0bb-4ece-9256-714232d34612" />
When dealing with several tables, sometimes, it is necessary to join them in order to display and summarize data. Therefore, for the population analysis, i joined the county and county population tables using county_id, which is the foreign key in the county_population table.
<img width="813" height="370" alt="image" src="https://github.com/user-attachments/assets/33e94c2e-8ae1-46de-8d07-95f9b3b734b7" />

One of the objectives after joining the tables was to Show each county's name, former province and total population, sorted from largest to smallest population.
<img width="725" height="282" alt="image" src="https://github.com/user-attachments/assets/3feb3076-f1f4-4bba-8b29-7247ac9175f5" />

Still on sorting, the other objective was to sort county names and households with numbers above 300,000
<img width="534" height="256" alt="image" src="https://github.com/user-attachments/assets/7686756c-6319-4f8b-803b-5a1e304297aa" />

Still focusing on joining tables and extracting data. also added a new table revealing the former provinces and their new capitals. joinin tables allowed data to be analyzed and assess through avg and sum for households and top population 
<img width="844" height="115" alt="image" src="https://github.com/user-attachments/assets/c781dc62-fe6e-4211-9d6d-27998d940b1d" />
<img width="745" height="131" alt="image" src="https://github.com/user-attachments/assets/e296ecc6-eee2-44e2-94eb-e6d98376bc7c" />
<img width="1039" height="126" alt="image" src="https://github.com/user-attachments/assets/5943c770-5a4f-4162-977d-2cbc4badf459" />
<img width="474" height="270" alt="image" src="https://github.com/user-attachments/assets/5addf011-c48c-494a-874e-9cfec874e331" />
<img width="781" height="243" alt="image" src="https://github.com/user-attachments/assets/b26ca549-275e-4068-aab1-d02bdc60d171" />
<img width="965" height="137" alt="image" src="https://github.com/user-attachments/assets/eb1f3d68-e395-4077-b500-59406cde9ca1" />




