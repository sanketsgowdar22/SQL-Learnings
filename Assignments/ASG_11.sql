-- ASSIGNMENT ON MAX & MIN

use batch10;

select * from emp;

-- 01. WAQTD the first name and last name of the employee earning the maximum salary.
select first_name,last_name
from emp
where sal in (
select max(sal)
from emp);

-- 02. WAQTD the first name and last name of the employee earning the minimum salary.
select first_name,last_name
from emp
where sal in (
select min(sal)
from emp);

-- 03. WAQTD the first name, last name, and joining date of the employee who joined before
-- all other employees (the earliest joining date).
select first_name,last_name,hiredate
from emp
where hiredate = (
select min(hiredate)
from emp);

-- 04. WAQTD the first name, last name, and joining date of the employee who joined last (the
-- latest joining date).
select first_name,last_name,hiredate
from emp
where hiredate = (
select max(hiredate)
from emp);

-- 05. WAQTD the first name, last name, and commission of the employee who earns the
-- minimum commission.
select first_name,last_name,comm
from emp
where comm in (
select min(comm)
from emp);

-- 06. WAQTD the first name, last name, salary, and commission of the employee earning the
-- maximum commission.
select first_name,last_name,comm
from emp
where comm in (
select max(comm)
from emp);

-- 07. WAQTD the details of the employee having the greatest employee number.
select *
from emp
where empno in (
select max(empno)
from emp);

-- 08. WAQTD the details of the employee(s) having the earliest joining date.
select *
from emp
where hiredate in (
select min(hiredate)
from emp);

-- 09. WAQTD the details of the employee(s) earning the least annual salary.
select *
from emp
where sal*12 in (
select min(sal*12)
from emp);

-- 10. WAQTD the first name, last name, and annual salary of employees whose annual salary is
-- greater than all Python Interns.
select first_name,last_name,sal*12 as annual_salary
from emp
where sal*12 > all (
select sal*12
from emp
where job in ('Python Intern'));
