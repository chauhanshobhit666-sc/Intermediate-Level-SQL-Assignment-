#Assignment 2



Select * From company_table;
Select * From department_table;
Select * From employee_table;


#Qestion 1 - Query all rows from Department table?
Select * From department_table;

#Question 2 - Change the name of department with id = 1 to 'Management'?
SET SQL_SAFE_UPDATES = 0;
Update department_table set name = 'Management' where id = 1; 

#Question 3 - Delete employees with salary greater than 100000?
Delete from employee_table where salary > 100000; 

#Question 4 - Query the names of companies?
Select distinct name from company_table;

#Question 5 - Query the name and city of every employee?
Select name, city from employee_table;

#Question 6 - Query all companies with revenue greater than 5000000?
Select name from company_table
Where Revenue > 5000000;

#Question 7 - Query all companies with revenue smaller than 5000000?
Select name from company_table
Where Revenue < 5000000;

#Question 8 - Query all companies with revenue smaller than 5000000, but you cannot use the '<' operator?
Select name from company_table
Where Revenue between 0 and 5000000;

#Question 9 - Query all employees with salary greater than 50000 and smaller than 70000?
Select name from employee_table
Where salary > 50000 and salary < 70000;

#Question 10 -  Query all employees with salary greater than 50 000 and smaller than 70 000, but you cannot use BETWEEN?
Select name from employee_table
Where salary > 50000 and salary < 70000;

#Question 11 - Query all employees with salary equal to 80000?
Select name from employee_table
Where salary = 80000;

#Question 12 - Query all employees with salary not equal to 80000?
Select name from employee_table
Where salary <> 80000;

#Question 13 - Query all departments (each name only once)?
Select distinct name from department_table;

#Question 14 - Query names of all employees together with id of department they work in, but you cannot use JOIN?
Select name, department_id from employee_table;

#Question 15 - Query names of all employees together with id of department they work in, using JOIN?
Select a.name, b.id from employee_table a
Inner Join department_table b
On a.department_id = b.id;

#Question 16 - Query name of every company together with every department?
Select a.name, b.name from company_table a
Cross Join department_table b;

#Question 17 - Query employee name together with the department name that they are not working?
Select a.name, b.name from employee_table a
Cross Join department_table b
Where a.department_id <> b.id;

#Question 18 - Query names of every company and change the name of column to 'Company'?
Select name as 'Company' from company_table;

#Question 19 -  Query the city wise salary?
Select city, sum(salary) from employee_table
Group By city;

#Question 20 - Query the highest revenue company name?
Select name from company_table
Order By revenue desc
Limit 1;

