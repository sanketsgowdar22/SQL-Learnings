use batch10;

-- WAQTD name of an employee and manager salary, if employee and manager are earning more than 30000
select e1.first_name,e2.sal
from emp e1 join emp e2
on e1.mgr = e2.empno
where e1.sal > 30000 and
e2.sal > 30000;

-- WAQTD employee name and manager hiredate if manager was hired before 2024
select e1.first_name,e2.hiredate
from emp e1 join emp e2
on e1.mgr = e2.empno
where year(e2.hiredate) < 2024;

-- WAQTD employee name and manager commission if employee working as Python Developer and manager works in department number 10.
select e1.first_name,e2.comm
from emp e1 join emp e2
on e1.mgr = e2.empno
where e1.job in ('Python Developer') and
e2.deptno in (10);

-- WAQTD employee name and manager name and their salaries if employee earns more than manager
select e1.first_name,e1.sal,e2.first_name,e2.sal
from emp e1 join emp e2
on e1.mgr = e2.empno
where e1.sal > e2.sal;

-- WAQTD employee name and hiredate, and manager name, manager hiredate if manager was hired before employee
select e1.first_name,e1.hiredate,e2.first_name,e2.hiredate
from emp e1 join emp e2
on e1.mgr=e2.empno
where e2.hiredate < e1.hiredate;

-- 	WAQTD employee name,manager name & employee location for the the employee working as Python Developer
select e1.first_name,e2.first_name,d1.loc
from emp e1 join emp e2 
on e1.mgr=e2.empno
inner join dept d1
on d1.deptno = e1.deptno
where e1.job in ('Python Developer');

-- 
select e1.first_name,e2.sal,d2.loc
from emp e1 join emp e2
on e1.mgr=e2.empno
inner join dept d2
on e2.deptno=d2.deptno
where e2.job in ('Java Developer');

-- 
select e1.first_name,e1.sal,e2.first_name,e2.sal,d1.dname
from emp e1 join emp e2
on e1.mgr = e2.empno
inner join dept d1
on e1.deptno = d1.deptno
where e1.sal > e2.sal;

-- 
select e1.first_name,e1.sal,e2.first_name,d2.dname
from emp e1 join emp e2
on e1.mgr = e2.empno
inner join dept d2
on e2.deptno = d2.deptno
where d2.loc in ('Hyderabad') 
and e2.sal > 40000;

-- 
select e1.first_name,d1.dname,e2.first_name,d2.dname
from emp e1 join emp e2
on e1.mgr = e2.empno
inner join dept d1
on e1.deptno = d1.deptno
inner join dept d2
on e2.deptno = d2.deptno
where d1.loc = d2.loc;

-- 
select e1.first_name,e1.hiredate,e2.hiredate
from emp e1 join emp e2
on e1.mgr = e2.empno
inner join dept d1
on e1.deptno = d1.deptno
where e2.hiredate < e1.hiredate
and d1.dname in ('Java');

-- WAQTD employee name,employee salary,employee hiredate,
-- manager name,manager hiredate,manager commission,
-- manager's manager name,manager's manager job,manager's manager hiredate,
-- employee department number & name , manager location , manager's manager department name ,
-- manager's manager location if the employee are getting salary more than 1000 and hired between 2001 to 2003,
-- manager's are working as analyst president and they are getting salary and their commision is in between 1 lakh to 3 lakh,
-- manager's managers job has the character A and they are getting commision and they are hired in the year 2022
-- and employee department name has 5 characters and managers location is in Banglore,Thailand and
-- manager's manager department name should not start with the character Z

-- ANSI
select e1.first_name,e1.sal,e1.hiredate,
e2.first_name,e2.hiredate,e2.comm,
e3.first_name,e3.job,e3.hiredate,
d1.deptno,d1.dname,
d2.loc,
d3.dname,d3.loc

from emp e1 join emp e2
on e1.mgr=e2.empno
join emp e3
on e2.mgr=e3.empno
inner join dept d1
on e1.deptno = d1.deptno
inner join dept d2
on e2.deptno = d2.deptno
inner join dept d3
on e3.deptno = d3.deptno

where e1.sal > 1000 
and year(e1.hiredate) between 2001 and 2003 
and e2.job in ('Analyst','President') 
and e2.job is not null
and e2.comm between 100000 and 300000
and e3.job like '%A%'
and e3.comm is not null
and year(e3.hiredate) = 2022
and d1.dname like '_____'
and d2.loc in ('Banglore','Thailand')
and d3.dname not like 'Z%';

-- Oracle
select e1.first_name,e1.sal,e1.hiredate,
e2.first_name,e2.hiredate,e2.comm,
e3.first_name,e3.job,e3.hiredate,
d1.deptno,d1.dname,
d2.loc,
d3.dname,d3.loc
from emp e1, emp e2,emp e3,dept d1,dept d2,dept d3
where e1.mgr = e2.empno
and e2.mgr = e3.empno
and e1.deptno = d1.deptno
and e2.deptno = d2.deptno
and e3.deptno = d3.deptno

and e1.sal > 1000 
and year(e1.hiredate) between 2001 and 2003 
and e2.job in ('Analyst','President') 
and e2.job is not null
and e2.comm between 100000 and 300000
and e3.job like '%A%'
and e3.comm is not null
and year(e3.hiredate) = 2022
and d1.dname like '_____'
and d2.loc in ('Banglore','Thailand')
and d3.dname not like 'Z%';

