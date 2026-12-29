-- Zero parameter  stored procedure

use batch10;

Delimiter $$
Create procedure Employee_Deatils()
Begin
	select *
    from emp;
End $$
Delimiter ;

call Employee_Deatils();

-- Create a procedure to get the employee details who are getting salary more than 50000 and working in the department 20
Delimiter ##
create procedure Emp_sal_deatils()
begin
	select *
    from emp
    where sal > 50000 
    and deptno in (20);
end ##
delimiter ;

call Emp_sal_deatils();
 