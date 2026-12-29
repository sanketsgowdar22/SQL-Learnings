select length('Sanket');

select length('Sanket')
from dual;


use batch10;

-- WAQTD name and job of an employee whose name has exactly 7 characters without using like operator. 
select first_name,job
from emp
where length(first_name) = 7;

-- WAQTD details of employee whose job has 5 characters. 
select *
from emp
where length(job) = 5; 

-- WAQTD employee full name
select concat(first_name," ",last_name) as full_name
from emp;

-- WAQTD employee names in uppercase
select upper(first_name)
from emp;

-- WAQTD employee names in lowercase
select lower(first_name)
from emp;

-- WAQTD employee names whose name satrtswith character 'A' without using like operator.
select *
from emp
where substr(first_name,1,1) = 'A';

-- WAQTD name of the emmployees where employee names endswith character 'A' without using like operator.
select *
from emp
where substr(first_name,-1,1) = 'A';

-- WAQTD employee details where job starts with character 'A' end with 'R'.
select *
from emp
where substr(job,1,1) = 'A' 
and substr(job,-1,1) = 'R';

-- WAQTD first half of employee name.
select first_name,substr(first_name,1,(length(first_name)) /2 )
from emp;

-- WAQTD second half of employee names.
select first_name,substr(first_name,length(first_name) /2 +1 )
from emp;

-- WAQTD name and job of an employee whose job endswith 'PER'.
select first_name,job
from emp
where substr(job,-3) = 'PER';

-- Trim Function
select trim(' Banglore ');

select trim('*' from '**Banglore**');

select trim(both'*' from '**Banglore**');

select trim(leading '*' from '**Banglore**');

select trim(trailing '*' from '**Banglore**');

-- Replace Function
select replace('SQL is hard to learn','hard','easy');

-- Lpad Function
select lpad('5761',10,'*');

-- Rpad Function
select rpad('5761',10,'*');


-- WAQTD replace ANA with XYZ in BANANA.
select replace ('BANANA','ANA','XYZ');

-- WAQTD replace AB with XY in ABABABAB.
select replace('ABABABAB','AB','XY');

-- WAQTD replace ABC with X in ABCABCABC.
select replace('ABCABCABC','ABC','X');

-- WAQTD replace ISS with XX in MISSISSIPPI.
select replace('MISSISSIPPI','ISS','XX');

-- WAQTD replace AA with X in AAAAABBBBB.
select replace('AAAAABBBBB','AA','X');

-- WAQTD replace BASE with SQL in DATABASE DATABASE.
select replace('DATABASE DATABASE','BASE','SQL');

-- WAQTD replace 12 with ABC in 123123123.
select replace('123123123','12','ABC');

-- WAQTD replace CO with COCO in COCONUT.
select replace('COCONUT','CO','COCO');

-- WAQTD remove DEF from ABCDEFABCDEF.
select replace('ABCDEFABCDEF','DEF','');

-- WAQTD replace GOOD with BEST in GOOD GOOD MORNING
select replace('GOOD GOOD MORNING','GOOD','BEST');