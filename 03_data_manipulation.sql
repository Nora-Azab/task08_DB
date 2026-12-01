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
--Q06. Retrieve employees hired in the year 2020.
select *
from sales.employees
--where hire_date  between '2020-01-01' and '2020-12-31'
where hire_date >= '2020-01-01' and hire_date < '2021-01-01'   -- between: (>= & <=)   it's wrong

/*
select hire_date
from sales.employees
order by hire_date
------
select GETDATE().YEAR   --wrong

select  YEAR(GETDATE()) --2026
select  eomonth(GETDATE()) --2026-12-31
select  eomonth('2026-02-01') --2026-02-28
*/
--==============================================
--Q07. List employees whose last names start with 'S'.
select *
from sales.employees
where last_name like 'S%'
--==============================================
--Q08. Display the top 10 highest-paid employees.
select top 10 *
from sales.employees
order by salary desc
--==============================================
--Q09. Find employees with salaries between 40000 and 60000.
select *
from sales.employees
where salary between 40000 and 60000
--==============================================
--Q10. Show employees with names containing the substring 'man'.

select trim(CONCAT(first_name , ' ' , last_name)) as [full name]
from sales.employees
where CONCAT(first_name , ' ' , last_name) like '%man%'

--trim() due to null :)
/*
--test :
insert into sales.employees(first_name)
values('man')
insert into sales.employees(first_name , last_name)
values('ma' , 'n')
-----
select CONCAT(first_name , '   ' , last_name) as [full name]
from sales.employees
*/
-----
/*
select *
from sales.employees    -- 1 row
where first_name like '%man%'
--------
select *             -- 4 rows
from sales.employees
where last_name like '%man%'

-------
select *               -- 5 rows     wrong => 
from sales.employees
where first_name+last_name like '%man%'     --1. 'hgma' + 'ndlkdlk'   => will appear but it's wrong
--                                            2.  'man' + null        => will not appear because  null + any thing = null     
*/
--==============================================
--Q11. Display employees with a NULL value in the "hire_date" column.
select *
from sales.employees
where hire_date is null
--==============================================
--Q12. Select employees with a salary in the set (40000, 45000, 50000).
select *
from sales.employees
where salary in(40000,45000,50000)

/*
insert into sales.employees(salary)
values(50000)
*/
--==============================================
--Q13. Retrieve employees hired between '2020-01-01' and '2021-01-01'.
select *
from sales.employees
where hire_date between '2020-01-01' and '2021-01-01'

--==============================================
--Q14. List employees with salaries in descending order.
select *
from sales.employees
order by salary desc
--==============================================
--Q15. Show the first 5 employees ordered by "last_name" in ascending order.
select top 5 *
from sales.employees
order by last_name asc
--==============================================
--Q16. Display employees with a salary greater than 55000 and hired in 2020.
select *
from sales.employees
--where salary > 55000 and year(hire_date)='2020'
----using year() in where -> will make sql server prevent using index and its benifits so
where salary > 55000 and hire_date>='2020-01-01' and hire_date <'2021-01-01'
--to allow efficient index usage if there is index on hire_date :)
--==============================================
--Q17. Select employees whose first name is 'John' or 'Jane'.
select *
from sales.employees
where first_name in ('John' , 'Jane')

/*
insert into sales.employees(first_name)
values('Jane'),('John')
*/
--==============================================
--Q18. List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
select *
from sales.employees
where salary <= 55000 and hire_date > '2022-01-01'

--==============================================
--Q19. Retrieve employees with a salary greater than the average salary.
--select *
--from sales.employees
--where salary > avg(salary) -- wrong    An aggregate may not appear in the WHERE clause
-------
-- avg = 132031.408118
select *
from sales.employees
where salary > (select avg(salary) from sales.employees)
--==============================================
--Q20.Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)

select *
from sales.employees
order by salary desc
offset 2 rows
fetch next 5 rows only

--offset n rows fetch next m rows  => must with order by :)
--==============================================
--Q21. List employees hired after '2021-01-01' in alphabetical order.
select *
from sales.employees
where hire_date > '2021-01-01'
order by first_name , last_name

----test if f_name null -> come first in the order :)
--insert into sales.employees(last_name , hire_date)
--values('dodo' , '2021-01-02')
--==============================================
--Q22. Retrieve employees with a salary > 50000 and last name not starting with 'A'.
select *
from sales.employees
where salary>50000 and last_name like '[^A]%'

--==============================================
--Q23. Display employees with a salary that is not NULL.
select *
from sales.employees
where salary is not null

--insert into sales.employees(first_name)
--values('nour')
--==============================================
--Q24. Show employees with names containing 'e' or 'i' and a salary > 45000.
select *
from sales.employees
where salary > 45000 and (first_name like '%[ei]%' or last_name like '%[ei]%' )
--==============================================

