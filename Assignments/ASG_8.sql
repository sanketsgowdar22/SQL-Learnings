-- ASSIGNMENT ON CASE 1

use batch10;

select * from emp;

-- 01.WAQTD the first name and last name of the employees earning more than Naveen
select first_name,last_name
from emp
where sal > (	select sal
				from emp
                where first_name in ('Naveen'));
                
-- 02.WAQTD the first name, last name, and salary of the employees earning less than  Sindhu
select first_name,last_name,sal
from emp
where sal < (	select sal
				from emp
                where first_name in ('Sindhu'));
                
-- 03.WAQTD the first name, last name, and department number of the employees working in
-- the same department as Sushma
select first_name,last_name,deptno
from emp
where deptno in (	select deptno
					from emp
					where first_name in ('Sushma'));
                    
-- 04.WAQTD the first name, last name, and job of all the employees working in the same
-- designation as Chidanand
select first_name,last_name,job
from emp
where job in (	select job 
				from emp
                where first_name in ('Chidanand'));
                
-- 05.WAQTD the employee number, first name, last name, and annual salary of employees
-- whose annual salary is greater than Bhavana's annual salary. 
select empno,first_name,last_name,sal * 12 as annual_salary
from emp
where sal*12 > (	select sal*12
					from emp 
                    where first_name in ('Bhavana'));
                    
-- 06.WAQTD the first name, last name, and joining date of the employees who joined before
-- Gagana. 
select first_name,last_name,hiredate
from emp
where hiredate < (	select hiredate
					from emp
                    where first_name in ('Gagana'));
                    
-- 07.WAQTD the first name, last name, and joining date of the employees who joined after
-- Shashank.
select first_name,last_name,hiredate
from emp
where hiredate < (	select hiredate
					from emp
                    where first_name in ('Shashank'));
                    
-- 08.WAQTD the first name, last name, and salary of the employees earning less than the
-- employee whose employee number is 1033. 
select first_name,last_name,sal
from emp
where sal < (	select sal
				from emp
                where empno in (1033));
                
-- 09.WAQTD all the details of employees who joined before Swaroop.
select *
from emp
where hiredate < (	select hiredate
					from emp
                    where first_name in ('Swaroop'));
                    
-- 10.WAQTD the first name, last name, and employee number of employees earning more
-- than Rohini.
select first_name,last_name,empno
from emp
where sal > (	select sal
				from emp
                where first_name in ('Rohini'));
                
-- 11.WAQTD the first name, last name, and salary of employees earning more than Sushma but
-- less than Rohini.
select first_name,last_name,sal
from emp
where sal > (	select sal
				from emp
                where first_name in ('Sushma')) and
	sal < (	select sal
			from emp
            where first_name in ('Rohini'));
            
-- 12.WAQTD all the details of employees working in Department 20 and having the same
-- designation as Sanket. 
select *
from emp
where deptno in (20) and
	  job in (	select job 
				from emp
                where first_name in ('Sanket'));
                
-- 13.WAQTD all the details of employees working as Java Developer in the same department
-- as Apeksha. 
select * 
from emp
where job in ('Java Developer') and
	  deptno in (	select deptno
					from emp
                    where first_name in ('Apeksha'));
                    
-- 14.WAQTD the first name, last name, and joining date of employees who joined after '2021-
-- 01-01' and before Nayana.
select first_name,last_name,hiredate
from emp
where hiredate > '2021-01-01' and
	  hiredate < (	select hiredate
					from emp
                    where first_name in ('Nayana'));
                    
-- 15.WAQTD the first name, last name, salary, and annual salary of employees whose salary is
-- less than Ullas and greater than ₹50,000. 
select first_name,last_name,sal,sal*12 as annual_salary
from emp
where sal <	(	select sal
				from emp
                where first_name in ('Ullas')) and
		sal > 50000;
        
-- 16.WAQTD all the details of employees who earn more than Sanket but less than Sushma. 
select *
from emp
where sal > (	select sal
				from emp
                where first_name in ('Sanket')) and
	  sal < (	select sal
				from emp
                where first_name in ('Sushma'));
                
-- 17.WAQTD the first name and last name of employees whose first name starts with 'A' and
-- who work in the same department as Irfan.
select first_name,last_name
from emp
where first_name like 'A%' and
	  job in (	select job
				from emp
                where last_name in ('Irfan'));
                
-- 18.WAQTD the first name, last name, and commission of employees who earn a commission
-- and work in the same designation as Naveen. 
select first_name,last_name,comm
from emp
where comm is not null and
	  job in (	select job
				from emp
                where first_name in ('Naveen'));
                
-- 19.WAQTD all the details of employees working as Python Intern in the same department as
-- Namitha. 
select *
from emp
where job in ('Python Intern') and
	  deptno in (	select deptno
					from emp
                    where first_name in ('Namitha'));
                    
-- 20.WAQTD the first name, last name, salary, and job of employees whose annual salary is
-- greater than Sanket's annual salary and less than Shivani's annual salary.
select first_name,last_name,sal,job
from emp
where sal*12 > (	select sal*12
					from emp
                    where first_name in ('Sanket')) and
	 sal*12 < (	select sal*12
					from emp
                    where first_name in ('Shivani')); 
                    

 
                

                    

                    
