-- ASSIGNMENT ON TYPES OF SUB QUERY

use batch10;

select * from emp;
select * from dept;

-- 01.WAQTD the first name and last name of employees earning a salary more than all Python
-- Interns.
select first_name,last_name
from emp
where sal > all (
select sal 
from emp
where job in ('Python Interns'));

-- 02. WAQTD the details of employees who joined after all Python Interns.
select *
from emp
where hiredate > all (
select hiredate
from emp
where job in ('Python Interns'));

-- 03. WAQTD the first name, last name, and salary of employees earning less than at least one
-- ETL Developer.
select first_name,last_name,sal
from emp
where sal < any (
select sal
from emp
where job in ('ETL Developer'));

-- 04. WAQTD the first name, last name, and joining date of employees who joined before all
-- ETL Developers.
select first_name,last_name,hiredate
from emp
where hiredate < all (
select hiredate
from emp
where job in ('ETL Developer'));

-- 05. WAQTD the first name and last name of employees who joined after all ETL Developers
-- and earn a salary greater than all Python Interns.
select first_name,last_name
from emp
where hiredate > all (
select hiredate
from emp
where job in ('ETL Developers')) 
and sal > all(
select sal
from emp
where job in ('Python Intern'));

-- 06. WAQTD the details of employees working as Python Intern and who joined before at least
-- one Python Developer.
select *
from emp
where job in ('Python Intern') and
hiredate < any(
select hiredate
from emp
where job in ('Python Developer'));

-- 07. WAQTD the details of employees working in the Python or Data Analyst departments.
select *
from emp
where deptno in (
select deptno
from dept
where dname in ('Python','Data Analyst'));

-- 08. WAQTD the department names of employees whose first names are Hemanth, Shivani,
-- and Abhishek.
select dname
from dept
where deptno in (
select deptno
from emp
where first_name in ('Hemanth','Shivani','Abhishek'));

-- 09. WAQTD the details of employees working in Bangalore or Chennai.
select *
from emp
where deptno in (
select deptno
from dept
where loc in ('Banglore','Chennai'));

-- 10. WAQTD the first name and last name of employees who joined after all employees of
-- Department 10.
select first_name,last_name
from emp
where hiredate > all(
select hiredate
from emp
where deptno in (10));

-- 11.WAQTD the 2nd minimum salary.
select max(sal)
from emp
where sal < (
select max(sal)
from emp);

-- 12. WAQTD the 5th maximum salary.
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp))));

-- 13. WAQTD the first name and last name of the employee earning the 3rd maximum salary.
select first_name,last_name
from emp 
where sal in (
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp)));

-- 14. WAQTD the employee number of the employee earning the 2nd maximum salary.
select empno
from emp
where sal in (
select max(sal)
from emp
where sal < (
select max(sal)
from emp));

-- 15. WAQTD the department name of the employee getting the 4th maximum salary.
select dname
from dept
where deptno in (
select deptno
from emp
where sal in (
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp)))));

-- 16. WAQTD the details of the employee who joined 2nd.
select *
from emp
where hiredate in (
select max(hiredate)
from emp
where hiredate < (
select max(hiredate)
from emp));

-- 17. WAQTD the first name and last name of the employee who joined just before the last
-- employee (2nd latest joining date).
select first_name,last_name
from emp
where hiredate in (
select max(hiredate)
from emp
where hiredate < (
select max(hiredate)
from emp));

-- 18. WAQTD the location of the employee who joined first.
select loc
from dept
where deptno in (
select deptno
from emp
where hiredate in (
select min(hiredate)
from emp));

-- 19. WAQTD the details of the employee earning the 7th minimum salary.
select *
from emp
where sal in (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp
where sal > (
select min(sal)
from emp ))))))));

-- 20. WAQTD the department name of the employee getting the 2nd maximum salary.
select dname
from dept
where deptno in (
select deptno
from emp
where sal in (
select max(sal)
from emp
where sal < (
select max(sal)
from emp)));