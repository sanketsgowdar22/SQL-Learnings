-- TEST 02

use batch10;

-- 01.WAQTD employees who are not managers
select *
from emp
where empno not in (	select mgr
						from emp
                        where mgr is not null);
                        
-- 02.WAQTD employee who work in department having department name Python or Java 
select *
from emp
where deptno in (
select deptno
from dept
where dname in ('Python','Java'));

-- 03.WAQTD employees who does not work in department located in Banglore or Chennai
select *
from emp
where deptno in (	
select deptno
from dept
where loc not in ('Banglore','Chennai'));

-- 04.WAQTD employees who report to the highest paid manager.
select *
from emp
where mgr in (	select empno
				from emp
				where sal in (	select max(sal)
				from emp
				where empno in (	select mgr
					from emp
					where mgr is not null)));

-- 05.WAQTD employees who belong to the department having the maximum number of employees
select *
from emp
where deptno in (	select deptno
					from emp
					group by deptno
					having count(*) >= all (	select count(*)
												from emp
												group by deptno));

-- 06.WAQTD employee who work in departmemnt where the maximum salary is 
-- greater than the company's average salary
select *
from emp
where deptno in (	select deptno
					from emp
					group by deptno
					having max(sal) > (	select avg(sal)
										from emp));

-- 07.WAQTD managers who have more than 2 employees reporting to them 
-- and earn more than the average salary
select *
from emp
where empno in (	select mgr
					from emp
                    group by mgr
                    having count(*) > 2 ) and
	  sal > (	select avg(sal)
				from emp);

-- 08.WAQTD employees who earn more than the average salary of all the 
-- employees in department number 30
select *
from emp
where sal > (	select avg(sal)
				from emp
				where deptno in (30));

-- 09.WAQTD employees who belong to the department having more than 3 employees
select *
from emp
where deptno in (	select deptno
					from emp
                    group by deptno
                    having count(*) > 2);
                    
-- 10.WAQTD employees who report to manager having the job role of Python Developer
select *
from emp
where empno in (	select mgr
					from emp
                    where job in ('Python Developer'));