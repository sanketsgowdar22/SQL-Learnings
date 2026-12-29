-- One parameter  stored procedure

use batch10;

Delimiter $$
create procedure dept_emp(in dno int)
begin
	select *
    from emp
    where deptno in (dno);
end $$
delimiter ;

call dept_emp(10);