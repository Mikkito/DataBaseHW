\encoding UTF8
WITH RECURSIVE AllSubordinates AS (
    -- прямые подчиненные
    SELECT  EmployeeID, ManagerID FROM Employees
    UNION ALL
    -- подчиненные подчиненных
    SELECT e.EmployeeID, s.ManagerID FROM Employees e
    INNER JOIN AllSubordinates s ON e.ManagerID = s.EmployeeID
),
SubordinateCounts AS (
    -- Подсчет для каждого менеджера
    SELECT ManagerID, COUNT(*) AS TotalSubordinates
    FROM AllSubordinates GROUP BY ManagerID
)
SELECT e.EmployeeID, e.Name, e.ManagerID, d.DepartmentName, r.RoleName,
    STRING_AGG(DISTINCT p.ProjectName, ', ') AS Projects,
    STRING_AGG(DISTINCT t.TaskName, ', ') AS Tasks,
    COALESCE(sc.TotalSubordinates, 0) AS TotalSubordinates
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON e.RoleID = r.RoleID
-- Проекты по отделу сотрудника
LEFT JOIN Projects p ON p.DepartmentID = e.DepartmentID
-- Задачи, назначенные сотруднику
LEFT JOIN Tasks t ON t.AssignedTo = e.EmployeeID
-- Подсчет всех подчиненных
LEFT JOIN SubordinateCounts sc ON e.EmployeeID = sc.ManagerID
WHERE r.RoleName = 'Менеджер' AND COALESCE(sc.TotalSubordinates, 0) > 0
GROUP BY e.EmployeeID, e.Name, e.ManagerID, d.DepartmentName, r.RoleName, sc.TotalSubordinates
ORDER BY e.Name;