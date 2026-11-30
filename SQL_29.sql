-- NESTED SUBQUERY	

use batch10;

-- 01
select max(sal)
from emp
where sal < (	select max(sal)
				from emp
                where sal < (	select max(sal)
								from emp));
     
-- 02
select dname
from dept
where deptno in (	select deptno 
					from emp
                    where sal in (	select max(sal)
									from emp));
                                    
-- 03
select loc 
from dept
where deptno in (	select deptno
					from emp
                    where sal in (	select min(sal)
									from emp
                                    where sal > (	select min(sal)
													from emp)));
                                                    
-- 04
select first_name
from emp
where sal in (	select max(sal)
				from emp
				where deptno in (	select deptno
									from dept
									where dname in ('Python')));
                                    
-- 05
select dname 
from dept
where deptno in (	select deptno
					from emp
					where comm in (	select max(comm)
									from emp));
                                    
-- 06
select first_name 
from emp
where deptno in (	select deptno
					from dept
					where dname like '_A%');
