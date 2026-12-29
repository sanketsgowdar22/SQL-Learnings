select *
from emp
limit 10;

select *
from emp
limit 10 offset 2;

select *
from emp
limit 3 offset 5;

select distinct(sal)
from emp
order by sal desc
limit 1 offset 8;

-- WAQTD 26th , 27th and 29th and 33th of your employee record

select *
from (
select *,row_number() over() as rnk
from emp) as t
where rnk in (26,27,29,33);

-- waqtd 1st half of records from the employee table
select *
from (
select *,row_number() over() as rnk
from emp) as t
where rnk <= (
select count(*) /2
from emp);

-- waqtd 2nd half of records from the employee table
select *
from (
select *,row_number() over() as rnk
from emp) as t
where rnk >= (
select count(*) /2
from emp);

-- waqtd even number records of your employee table
select *
from (
select *,row_number() over() as rnk
from emp) as t
where rnk % 2 = 0;

-- waqtd odd number reords of your employee table
select *
from (
select *,row_number() over() as rnk
from emp) as t
where rnk % 2 != 0;

-- waqtd last 10 records in your employee table
select *
from (
select *,row_number() over() as rnk
from emp) as t
order by rnk desc
limit 10;
