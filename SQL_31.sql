use batch10;

-- WAQTD 15th maximum salary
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
from emp
where sal < (
select max(sal)
from emp
where sal < (
select max(sal)
from emp))))))))))))));

select sal
from emp e1
where (
select count(distinct(e2.sal))
from emp e2
where e2.sal > e1.sal ) in (15-1);

select e1.sal
from emp e1
where 14 in (
select count(distinct(sal))
from emp e2
where e2.sal>e1.sal );

select e1.sal
from emp e1
where (2,4,7,8) in (
select count(distinct(sal))
from emp e2
where e2.sal>e1.sal );

select sal
from emp e1
where (
select count(distinct(e2.sal))
from emp e2
where e2.sal > e1.sal ) in (2,4,6,8);

-- wqatd name and sal of employee geting 7th max sal
select e1.first_name,e1.sal
from emp e1
where (
select count(distinct(sal))
from emp e2
where e2.sal > e1.sal ) in (6);

-- wqatd dept details of emp getting 1st max sal
select e1.*
from emp e1
where (
select count(distinct(sal))
from emp e2
where e2.sal > e1.sal ) in (0);

-- waqtd loc of an emp who are getting 6th min sal 
select d1.loc
from emp e1 inner join dept d1
on e1.deptno = d1.deptno
where (
select count(distinct(sal))
from emp e2
where e2.sal < e1.sal ) in (5);


-- wqatd details of emp who are getting hired 2nd 
select e1.*
from emp e1 
where (
select count(distinct(hiredate))
from emp e2
where e2.hiredate > e1.hiredate ) in (1);

-- wqatd name of emp hired before last employee
select e1.first_name
from emp e1
where (
select count(distinct(hiredate))
from emp e2
where e2.hiredate > e1.hiredate ) in (1);

-- wqatd loc of emp who was hired 1st person
select d1.loc
from dept d1 inner join emp e1
on e1.deptno = d1.deptno
where (
select count(distinct(hiredate))
from emp e2
where e1.hiredate > e2.hiredate ) in (0);

select loc
from dept
where deptno in (
select deptno
from emp
where hiredate in (
select min(hiredate)
from emp));

-- wqatd emp details who are geting 2nd, 4th, 6th, 8th, 10th min sal
select *
from emp e1
where (
select count(distinct(e2.sal))
from emp e2
where e2.sal < e1.sal) in (1,3,5,7,9);