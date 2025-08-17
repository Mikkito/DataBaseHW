\encoding UTF8
WITH RECURSIVE Subordinates AS (
    -- прямые подчиненные Ивана Иванова
    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e WHERE e.EmployeeID = 1 UNION ALL

    -- подчиненные подчиненных
    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e INNER JOIN Subordinates s ON e.ManagerID = s.EmployeeID
)
SELECT s.EmployeeID, s.Name, s.ManagerID, d.DepartmentName, r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ') AS Projects,
    STRING_AGG(DISTINCT t.TaskName, ', ') AS Tasks,
    COUNT(DISTINCT t.TaskID) AS TotalTasks,
    COALESCE(sub.CountDirectReports, 0) AS DirectSubordinates
FROM Subordinates s
LEFT JOIN Departments d ON s.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON s.RoleID = r.RoleID

LEFT JOIN Projects p ON p.DepartmentID = s.DepartmentID

LEFT JOIN Tasks t ON t.AssignedTo = s.EmployeeID

LEFT JOIN (
    SELECT ManagerID, COUNT(*) AS CountDirectReports
    FROM Employees
    GROUP BY ManagerID
) sub ON s.EmployeeID = sub.ManagerID
GROUP BY s.EmployeeID, s.Name, s.ManagerID, d.DepartmentName, r.RoleName, sub.CountDirectReports
ORDER BY s.Name;