# Write your MySQL query statement below


-- Oracle syntax
-- select p.firstname,p.lastname,a.city,a.state
-- from person p,Address a
-- where p.personId =a.personId(+);

-- ANSI syntax
select p.firstname,p.lastname,a.city,a.state
from person p left join Address a
on p.personId =a.personId;



