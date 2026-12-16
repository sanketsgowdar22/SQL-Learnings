-- ASSIGNMENT ON CASE 1 & 2

use batch10;

select * from emp;

-- 01. WAQTD the first name and last name of employees earning more than Sanket in the
-- Data Engineer department.
select first_name,last_name
from emp
where sal > (
select sal
from emp 
where first_name in ('Sanket'))
and deptno in (
select deptno
from dept
where dname in ('Data Engineer'));

-- 02. WAQTD the details of employees working as ETL Developer in the Chennai location.
select *
from emp
where job in ('ETL Developer') 
and deptno in (
select deptno
from dept
where loc in ('Chennai'));

-- 03. WAQTD the first name, last name, and salary of employees earning more than Apeksha in
-- the Python department.
select first_name,last_name,sal
from emp
where sal > (
select sal
from emp
where first_name in ('Apeksha'))
and deptno in (
select deptno
from dept
where dname in ('Python'));

-- 04. WAQTD the details of employees working as Data Analyst in the Data Analyst department.
select *
from emp
where job in ('Data Analyst') 
and deptno in (
select deptno
from dept
where dname in ('Data Analyst'));

-- 05. WAQTD the first name, last name, salary, job, and joining date of employees working in
-- the Java department and who joined before Chaya.
select first_name,last_name,sal,job,hiredate
from emp
where hiredate < (
select hiredate
from emp
where first_name in ('Chaya'))
and deptno in (
select deptno
from dept
where dname in ('Java'));

-- 06. Display all the employees whose department name ends with 'a'.
select *
from emp
where deptno in (
select deptno
from dept
where dname like '%A');

-- 07. WAQTD the department name of employees whose first name contains the character 'A'.
select dname
from dept
where deptno in (
select deptno
from emp
where first_name like '%a%');

-- 08. WAQTD the department name and location of employees whose salary is ₹45,000.
select dname,loc
from dept
where deptno in (
select deptno
from emp
where sal = 45000);

-- 09. WAQTD the department name of employees who earn a commission.
select dname
from dept
where deptno in (
select deptno
from emp
where comm is not null);

-- 10. WAQTD the location of employees who earn a commission and work in Department 40.
select loc
from dept
where deptno in (
select deptno
from emp
where comm is not null 
and deptno in (40));