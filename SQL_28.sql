-- SUB QUERY
-- ANY and ALL Operators

use batch10;
select * from emp;
select * from dept;

-- 01
select first_name
from emp
where sal > all (	select sal
					from emp
                    where job in ('Python Developer'));
                    
-- 02
select first_name, sal
from emp
where sal < any (	select sal 
					from emp
                    where job in ('Java Developer'));
                    
-- 03
select first_name
from emp
where hiredate > all (	select hiredate
						from emp
                        where job in ('Data Engineer')) and
	sal > all (	select sal
				from emp
                where job in ('Python Developer'));
                
                