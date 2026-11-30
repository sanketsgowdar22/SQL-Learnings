-- ASSIGNMENT ON CASE 1

use batch10;

select * from emp;

-- WAQTD the first name and last name of the employees earning more than Naveen
select first_name,last_name
from emp
where sal > (	select sal
				from emp
                where first_name in ('Naveen'));
                
-- WAQTD the first name, last name, and salary of the employees earning less than  Sindhu
select first_name,last_name,sal
from emp
where sal < (	select sal
				from emp
                where first_name in ('Sindhu'));
                
-- WAQTD the first name, last name, and department number of the employees working in
-- the same department as Sushma
select first_name,last_name,deptno
from emp
where deptno in (	select deptno
					from emp
					where first_name in ('Sushma'));
                    
-- WAQTD the first name, last name, and job of all the employees working in the same
-- designation as Chidanand
select first_name,last_name,job
from emp
where job in (	select job 
				from emp
                where first_name in ('Chidanand'));
                
-- WAQTD the employee number, first name, last name, and annual salary of employees
-- whose annual salary is greater than Bhavana's annual salary. 
select empno,first_name,last_name,sal * 12 as annual_salary
from emp
where sal*12 > (	select sal*12
					from emp 
                    where first_name in ('Bhavana'));