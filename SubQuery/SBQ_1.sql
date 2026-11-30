-- Assignment 

use batch10;

select * from emp;
select * from dept;

-- 1.DISPLAY ALL THE EMPLOYEES WHOSE DEPARTMET NAMES ENDING 'S' 
select * 
from emp
where deptno in (	select deptno
					from dept
                    where dname like '%S');
                    
-- 2.QUERY TO DISPLAY THE EMPLOYEE NAMES WHO IS HAVING MAXIMUM SALARY IN 
-- DEPT NAME "PYTHON" 
select first_name
from emp
where sal in (	select max(sal)
					from emp
					where deptno in (	select deptno
										from dept
										where dname in ('PYTHON'))) and
	deptno in (	select deptno
				from dept
                where dname in ('PYTHON'));
                
-- 3.QUERY TO DISPLAY THE DEPT NAME WHO IS HAVING HIGHEST COMMISSION
select dname
from dept
where deptno in (	select deptno
					from emp
					where comm in (	select max(comm)
									from emp));
                                    
-- 4.QUERY TO DISPLAY THE EMPLOYEE NAMES WHOSE DEPARTMENT NAME HAS 2ND CHARACTER AS 'Y'
select first_name
from emp
where deptno in (	select deptno 
					from dept 
					where dname like '_Y%');
                    
-- 5.QUERY TO DISPLAY ALL THE EMPLOYEES WHO’S DEPT NUMBER IS SAME AS SANKET	
select *
from emp
where deptno in (	select deptno 
					from emp
					where first_name in ('SANKET'));
                    
-- 6.QUERY TO DISPLAY ALL THE EMPLOYEES IN 'PYTHON AND JAVA' DEPT
select * 
from emp
where deptno in (	select deptno 
					from dept
                    where dname in ('PYTHON','JAVA'));
                    
-- 7.LIST THE EMPLOYEES WHO HAS SALARY GREATER THAN GOWTHAM
select * 
from emp
where sal > (	select sal 
				from emp
                where first_name in ('GOWTHAM'));
                
-- 8. LIST DEPARTMENT NAME HAVING ATLEAST 3 DATA ANALYST
select dname 
from dept
where deptno in (	select deptno
					from emp
					where count(*) in (	select count(*)
										from emp
										where job in ('data analyst') and 
												count(*) > 3));




