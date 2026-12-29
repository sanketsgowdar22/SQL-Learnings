use batch10;
select * from emp;

select deptno from emp
union
select deptno from emp;

select deptno from emp
union all
select deptno from emp;

select version();

-- select deptno from emp
-- intersect 
-- select deptno from emp;

