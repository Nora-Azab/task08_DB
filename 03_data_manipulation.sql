--DATA MANIPULATION Exercises:
--==============================================
--Q01. Select all columns from the "employees" table.
--==============================================
select *
from sales.employees
--==============================================
--Q02. Retrieve only the "first_name" and "last_name" columns from the "employees" table.
select first_name , last_name
from sales.employees
--==============================================
--Q03. Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
---------------
select trim(CONCAT(first_name , ' ' , last_name)) as [full name]
from sales.employees

/*
select first_name + ' ' + last_name as [full name]
from sales.employees

------------------------------
--test case
--what if one of them is null? 
------------------------------
insert into sales.employees( last_name)
values('lastNameOnly')
-----
select * from sales.employees
-----
select first_name + ' ' + last_name as [full name]
from sales.employees
where first_name is null

-- result => full name => null                null + any thing = null

-----
--sol :)
select CONCAT(first_name ,'  ',last_name) as [full name]
from sales.employees
-----
select trim(CONCAT(first_name ,'  ',last_name)) as [full name]
from sales.employees
------------
--لو عايزة احدد ايه يتكتب لو الكولوم ب نال
select ISNULL(first_name , 'no first') 
from sales.employees
-----
select CONCAT(ISNULL(first_name , 'no first') , '  ' , ISNULL(last_name , 'no last')) as [full name]   -- no first  lastNameOnly
from sales.employees
*/
--==============================================
--Q04. Show the average salary of all employees. (Use AVG() function)

select avg(salary) as [avg salary]  -- 132851.722200
from sales.employees

/*
-----
select *
from sales.employees
where salary is null
-----
select COUNT(*)   --101   =>     it count all null and not null salaraies :)
from sales.employees
-----
select sum(salary)  --13285172.22
from sales.employees
-----
select sum(salary)/count(*)  --131536.358613   wrong
from sales.employees
-----
--avg() ignores null salarys
*/
--==============================================
--Q05. Select employees whose salary is greater than 50000.
select *
from sales.employees
where salary > 50000
--==============================================
