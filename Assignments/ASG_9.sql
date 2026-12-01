-- ASSIGNMENT ON CASE 2

use batch10;

select * from emp;

-- 01.WAQTD the department name of the employee whose first name is 'Suhas'.
select dname
from dept
where deptno in (	select deptno
					from emp
                    where first_name in ('Suhas'));
                    
-- 02.WAQTD the department name and location of the employee whose first name is 'Likitha'.
select dname,loc
from dept
where deptno in (	select deptno
					from emp
                    where first_name in ('Likitha'));
                    
-- 03.WAQTD the location of the employee whose employee number is 1032.
select loc
from dept
where deptno in (	select deptno
					from emp
                    where empno in (1020));
                    
-- 04.WAQTD the department name, location, and department number of employees whose
-- last name ends with 'R'. 
select dname,loc,deptno
from dept
where deptno in (	select deptno
					from emp
                    where last_name like '%R');
                    
-- 05.WAQTD the department name of employees working as Big Data Engineer.
select dname
from dept
where deptno in (	select deptno
					from emp
                    where job in ('Big Data Engineer'));
                    
-- 06.WAQTD the first name and last name of employees working in the Java department.
select first_name,last_name
from emp
where deptno in (	select deptno
					from dept
                    where dname in ('Java'));
                    
-- 07.WAQTD the first name, last name, and salary of employees working in the Hyderabad
-- location.
select first_name,last_name,sal
from emp
where deptno in (	select deptno
					from dept
                    where loc in ('Hyderabad'));
                    
-- 08.WAQTD the details of employees working in the Data Engineer department.
select *
from emp
where deptno in (	select deptno
					from dept
                    where dname in ('Data Engineer'));
                    
-- 09.WAQTD the details of employees along with their annual salary who are working in
-- Bangalore.
select * , sal*12 as annual_salary
from emp
where deptno in (	select deptno
					from dept
                    where loc in ('Banglore'));
                    
-- 10.WAQTD the first name and last name of employees working in the Python department.
select first_name,last_name
from emp
where deptno in (	select deptno 
					from dept
                    where dname in ('Python'));

