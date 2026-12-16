use batch10;

select * from emp;

-- 01
select *
from emp inner join dept
on emp.deptno = dept.deptno
where job in ('Python Developer') and
dname like '%Y%';

select *
from emp,dept
where emp.deptno = dept.deptno and
job in ('Python Developer') and
dname like '%Y%';

-- 02
select dname , sal
from emp inner join dept
on emp.deptno = dept.deptno
where dname in ('Python');

select dname,sal
from emp,dept
where emp.deptno = dept.deptno
and dname in ('Python');

-- 03
select dname,sal*12 as annual_salary
from emp inner join dept
on emp.deptno = dept.deptno
where sal > 40000;

select dname,sal*12 annual_salary
from emp,dept
where emp.deptno = dept.deptno
and sal > 40000;

-- 04
select dname,first_name
from emp inner join dept
on emp.deptno = dept.deptno
where dname like '%D%';

select dname,first_name
from emp,dept
where emp.deptno =dept.deptno
and dname like '%D%';

-- 05
select dname,first_name
from emp inner join dept
on emp.deptno = dept.deptno
where job in ('Data Engineer');

select dname,first_name
from emp,dept
where emp.deptno = dept.deptno 
and job in ('Data Engineer');

-- 06
select dname,job
from emp inner join dept
on emp.deptno = dept.deptno
where job like '%A%' 
and dname like '%A%';

select dname,job
from emp,dept
where emp.deptno = dept.deptno
and job like '%A%' 
and dname like '%A%';

-- 07
select dname,mgr
from emp inner join dept
on emp.deptno = dept.deptno
where mgr in (1005)
group by mgr,dname;

select dname,mgr
from emp,dept
where emp.deptno = dept.deptno
and mgr in (1005)
group by mgr,dname;

-- 08
select dname,hiredate
from emp inner join dept
on emp.deptno = dept.deptno
where year(hiredate) > 2023
and dname in ('Python','Java');

select dname,hiredate
from emp,dept
where emp.deptno = dept.deptno
and year(hiredate) > 2023
and dname in ('Python','Java');

-- 09
select first_name,last_name,dname
from emp inner join dept
on emp.deptno = dept.deptno
where comm is not null 
and dept.deptno in (20,40);

select first_name,last_name,dname
from emp,dept
where emp.deptno = dept.deptno
and comm is not null
and dept.deptno in (20,40);

-- 10
select dname,first_name,last_name
from emp inner join dept
on emp.deptno = dept.deptno
where loc in ('Banglore') 
and empno in (1002,1005,1010,1015,1020);

select dname,first_name,last_name
from emp,dept
where emp.deptno = dept.deptno
and loc in ('Banglore')
and empno in (1002,1005,1010,1015,1020);