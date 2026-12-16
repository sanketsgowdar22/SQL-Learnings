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
					where job in ('Data Analyst')
					group by deptno
					having count(*) >= 3);
                    
-- 9. DISPLAY THE DNAME OF AN EMPLOYEES WHO HAS  NO REPORTING MANAGER.
select dname
from dept
where deptno in (	select deptno
					from emp
					where mgr is null);
                    
-- 10. LIST ALL THE EMPLOYEES WHO ARE REPORTING TO LIKITHA MANAGER
select *,mgr
from emp
where mgr in (	select empno
				from emp
				where first_name in ('Likitha'));

-- 11. LIST EMPLOYEES FROM DATA ANALYTICS & PYTHON HAVING ATLEAST 2 REPORTING.
select *
from emp
where deptno in (
	select deptno
	from dept
	where dname in ('Data Analytics','Python')
and empno in(
	select mgr
	from emp
	where mgr is not null
	group by mgr
	having count(*) > 2
));

-- 12. DISPLAY THE DEPARTNAME OF THE EMPLOYEE WHOSE NAME DOES NOT STARTS WITH S AND SALARY BETWEEN 15000 TO 30000.
select dname
from dept
where deptno in (
select deptno
from emp
where first_name not like 'S%' 
and sal between 15000 and 30000);

-- 13. DISPLAY LOCATION OF EMPLOYEE WHOSE SALARY IS MINIMUM SALARY BUT SALARY IS GREATER THAN 20000
select LOC
from dept
where deptno in (
	select deptno
	from emp
	where sal in (
		select min(sal)
		from emp
		where sal > 20000
	)
);

-- 14. DISPLAY THE LOCATION OF AN EMPLOYEE IN JAVA DEPARTMENT.
select LOC
from dept
where deptno in (
	select deptno
	from dept
	where deptno in (
		select deptno
		from dept
		where dname in ('java')
	)
);

-- 15. DISPLAY THE DEPARTMENT'S LOCATION THAT IS HAVING GREATER THAN FOUR EMPLOYEES IN IT.
select LOC
from dept
where deptno in (
	select deptno
	from emp
	group by deptno 
	having count(*) > 4
);

-- 16. WRITE A QUERY TO DISPLAY ALL THE EMPLOYEE WHOSE JOB NOT SAME AS SANKET AND SALARY IS GREATER THAN ULLAS.
select *
from emp
where job not in (
	select job 
	from emp
	where first_name in ('Sanket')
) and
sal > (
	select sal
	from emp
	where first_name in ('Ullas')
);

-- 17. DISPLAY ALL THE EMPLOYEES WHO IS HAVING LOCATION IS SAME AS NAVEEN'S MANAGER
select LOC
from emp
where deptno in (
select deptno
from emp
where empno in (
	select mgr
	from emp
	where first_name in ('Naveen')
));
