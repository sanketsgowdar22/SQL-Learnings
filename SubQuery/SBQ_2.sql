use batch10;

-- 8.WAQTD manager details who are managing atleast 2 employees and earning more than company average salary
select *
from emp
where empno in (
select mgr
from emp
where sal > (
select avg(sal)
from emp )
and 
mgr is not null
group by mgr
having count(*) >=2);

-- 7.
select *
from emp
where empno in(
select mgr
from emp
where mgr is not null 
and
sal > (
select max(sal)
from emp
where mgr is not null ));

-- 6.
select *
from emp
where mgr in (
select mgr
from emp
where mgr is not null
group by mgr
having count(*) > 3);

-- 5.


-- 1. 
select *
from emp
where mgr in (select empno
from emp
where sal in (
select max(sal)
from emp
where mgr is not null ));

-- 2.
select *
from emp
where empno in (select mgr 
from emp
where mgr is not null
group by mgr
having count(*) > 2);

-- 3. 
select *
from emp
where mgr in (
select empno
from emp
where sal > (	select avg(sal)
				from emp));
