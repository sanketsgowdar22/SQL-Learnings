-- Out parameter  stored procedure

use batch10;

delimiter //
create procedure emp_count(out total int)
begin
	select count(*)
    into total
    from emp;
end //
delimiter ;

call emp_count(@total);
select @total ;

-- Create a procedure that should accept deptno as input and return the employee count
delimiter //
create procedure deptno_emp_count(in deno int , out total int)
begin
	select count(*)
    into total
    from emp
    where deptno = deno;
end //
delimiter ;

call deptno_emp_count(20,@total);
select(@total);