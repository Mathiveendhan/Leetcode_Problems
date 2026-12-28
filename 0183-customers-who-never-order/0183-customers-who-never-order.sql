# Write your MySQL query statement below


select c1.name as Customers 
from Customers c1 
where c1.id not in (
    select o1.customerId
    from Orders o1
    );