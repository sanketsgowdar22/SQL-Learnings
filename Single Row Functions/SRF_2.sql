-- Number based Single Row Function

-- Mod Function
select mod(10,2);

-- Power Function
select pow(2,3);

-- Round Function
select round(123456.1728,-1);

select round(123456.1728,-2);

select round(123456.1728,-4);

select round(123456.1728,0);

select round(123456.1728,1);

-- Queries Related to Employee Table
use batch10;

-- WAQTD name & salary of an employee who are getting salary in the multiple of 5 & 7.
select first_name,sal
from emp
where (
select mod(sal,5) = 0
and mod(sal,7) = 0);

-- MALAYALAM -> MBLCYDLEM
select concat(replace(substr('MALAYALAM',1,2),'A','B'),
replace(substr('MALAYALAM',3,2),'A','C'),
replace(substr('MALAYALAM',5,2),'A','D'),
replace(substr('MALAYALAM',1,2),'A','E'));