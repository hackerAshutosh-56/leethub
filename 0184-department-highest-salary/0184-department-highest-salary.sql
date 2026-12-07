SELECT D.name as Department, E.name as Employee , E.salary as Salary 
from employee E
left join department D
on E.departmentId=D.id
where E.salary=(
    SELECT MAX(salary)
    from employee 
    where departmentId=E.departmentId
)