-- Window Function

-- Row_Number()
use batch10;

select first_name,sal,row_number() over(order by sal desc) as rnk
from emp;

-- Rank()
select first_name,sal,rank() over(order by sal desc) as rnk
from emp;

-- Dense_Rank()
select first_name,sal,dense_rank() over(order by sal desc) as rnk
from emp;

-- WAQT assign a rank,row_number & dense_rank based on salary and display first_name & salary.
select first_name,sal,
row_number() over(order by sal desc) as rownumber,
rank() over(order by sal desc) as rnk,
dense_rank() over(order by sal) as drnk
from emp;

-- WAQTD 5th maximum salary
select sal
from (
select sal,dense_rank() over(order by sal desc) as drnk
from emp ) as T
where drnk = 5;

select *
from (
select *,dense_rank() over(order by sal desc) as drnk
from emp) as T
where drnk = 5;