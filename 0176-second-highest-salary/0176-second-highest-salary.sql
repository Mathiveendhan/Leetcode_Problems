-- # Write your MySQL query statement below

-- select salary as SecondHighestSalary 
-- from Employee  
-- order by salary asc 
-- limit 1,1;

-- select (
--     select salary
--     from employee
--     order by salary asc
--     limit 1,1
-- ) as SecondHighestSalary;


select max(salary) as SecondHighestSalary 
from employee
where salary<(
    select max(salary)
    from employee
    );


