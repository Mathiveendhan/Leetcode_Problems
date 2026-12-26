CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  declare off int;
  set off=N-1;
  RETURN (
      # Write your MySQL query statement below.
    --   select distinct salary
    --   from employee e1
    --   where N=(
    --     select count(distinct salary)
    --     from employee e2
    --     where e1.salary<=e2.salary
    --   )

    select distinct salary
    from employee
    order by salary desc
    limit off,1
  );
END