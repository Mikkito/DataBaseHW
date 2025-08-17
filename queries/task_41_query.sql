\encoding UTF8
WITH RECURSIVE Subordinates AS (
    SELECT  e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e WHERE e.ManagerID = 1 UNION ALL
    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e INNER JOIN Subordinates s ON e.ManagerID = s.EmployeeID
)
SELECT s.EmployeeID, s.Name, s.ManagerID, d.DepartmentName, r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ') AS Projects,
    STRING_AGG(DISTINCT t.TaskName, ', ') AS Tasks
FROM Subordinates s
LEFT JOIN Departments d ON s.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON s.RoleID = r.RoleID
LEFT JOIN Projects p ON p.DepartmentID = s.DepartmentID
LEFT JOIN Tasks t ON t.AssignedTo = s.EmployeeID
GROUP BY s.EmployeeID, s.Name, s.ManagerID, d.DepartmentName, r.RoleName ORDER BY s.Name;