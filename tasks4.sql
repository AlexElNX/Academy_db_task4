USE AcademyV3
GO

-- 4
--SELECT [Name], LastName
--FROM Teachers
--WHERE Salary > (SELECT AVG(Salary) FROM Teachers WHERE IsProfessor = 1);

-- 5
--SELECT [Name]
--FROM Groups 
--WHERE Id IN (SELECT GroupId FROM GroupsCurators GROUP BY GroupId HAVING COUNT(GroupId) > 1);


-- 9
SELECT [Name]
FROM Subjects
WHERE Id IN (SELECT SubjectId FROM Lectures GROUP BY SubjectId HAVING COUNT(*) = 
(SELECT MIN(LectureCount) FROM (SELECT COUNT(*) AS LectureCount FROM Lectures GROUP BY SubjectId)
AS counts));

