-- Questions

use batch10;

-- 01
select max(sal)
from emp
where sal < (	select max(sal)
				from emp
				where deptno in (30)) and
deptno in (30);

select max(sal)
from emp
where deptno in (30) and
		sal not in (	select max(sal)
						from emp
                        where deptno in (30));

-- 02
select dname
from dept
where deptno in (	select deptno
					from emp
					where sal in (	select max(sal)
									from emp
									where sal < (	select max(sal)
													from emp)));
                                                    
-- 03
select *
from emp
where hiredate <  (	select min(hiredate)
					from emp
                    where deptno in (10));
                    
-- 04
select *
from emp
where mgr in (	select empno
					from emp
					where deptno in (	select deptno
										from dept
										where loc in ('Chennai')));
                                        
-- 05
select *
from emp
where comm is not null and
	  deptno in (	select deptno
					from emp
                    where job in ('Python developer')
                    group by deptno
                    having count(*) >= 1);
                    
-- 06
select *
from emp
where sal > (	select sal
				from emp
				where first_name in ('Sanket')) and
	  deptno in (	select deptno
					from emp
                    where first_name in ('Gowtham'));
                    
-- 07
select *
from emp
where deptno in (	select deptno
					from emp
					where sal > 80000
                    group by deptno
					having count(*) >=1);
      
-- 08
select *
from emp
where deptno in (	select deptno
					from emp
                    group by deptno
                    having avg(sal) > 50000);
                    
-- 09
select *
from emp
where mgr in (	select empno
				from emp
                where deptno in (10));
                
-- 10
select *
from emp
where deptno in (	select deptno
from emp
where comm is not null
group by deptno
having count(*) >= 2);

-- 11
select *
from emp
where deptno in (	select deptno
					from dept
                    where loc in (	select loc 
									from dept
									where deptno in (10)));

-- 12
select *
from emp
where deptno in (	select deptno
					from emp
                    group by deptno
                    having sum(sal) > 100000);
                    
-- 13
select *
from emp
where mgr in (	select empno
				from emp
				where sal >  (	select avg(sal)
					from emp));

-- 14
select *
from emp
where deptno in (	select deptno
from emp
where sal in (	select avg(sal)
from emp
where sal > (	select avg(sal)
				from emp)));

-- 15
select *
from emp
where deptno in (	select deptno
					from emp
					group by deptno
					having max(sal) > (	select avg(sal)
										from emp));
                                        
-- 16
select *
from emp
where empno in (	select mgr
				from emp
                where mgr is not null
                group by mgr
                having count(*) > 2) and
		sal > (	select avg(sal)
				from emp) ;
                
-- 17
select *
from emp
where deptno in (	select deptno
					from emp
					group by deptno
					having count(*));
                    
-- 18
select avg(sal)
from emp