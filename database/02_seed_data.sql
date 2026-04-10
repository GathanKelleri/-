USE KafedraDB;
GO

INSERT INTO dbo.Categories (CategoryName, Salary)
VALUES
(N'Высшая', 4140),
(N'Первая', 3960),
(N'Вторая', 3780);
GO

INSERT INTO dbo.Cycles (CycleCode)
VALUES (N'СД'), (N'ОГСЭ');
GO

INSERT INTO dbo.Subjects (SubjectName, CycleId, Hours)
SELECT N'Практикум по решению задач на ЭВМ', cy.CycleId, 236 FROM dbo.Cycles cy WHERE cy.CycleCode = N'СД'
UNION ALL
SELECT N'Иностранный язык', cy.CycleId, 202 FROM dbo.Cycles cy WHERE cy.CycleCode = N'ОГСЭ'
UNION ALL
SELECT N'Информационные и коммуникационные технологии в образовании', cy.CycleId, 98 FROM dbo.Cycles cy WHERE cy.CycleCode = N'СД'
UNION ALL
SELECT N'Компьютерное моделирование', cy.CycleId, 98 FROM dbo.Cycles cy WHERE cy.CycleCode = N'СД'
UNION ALL
SELECT N'Методика обучения информатики', cy.CycleId, 141 FROM dbo.Cycles cy WHERE cy.CycleCode = N'СД'
UNION ALL
SELECT N'Основы теории информации', cy.CycleId, 85 FROM dbo.Cycles cy WHERE cy.CycleCode = N'СД';
GO

INSERT INTO dbo.Teachers (LastName, FirstName, MiddleName, CategoryId, Street, House, Apartment)
SELECT N'Костина', N'В.', N'В.', c.CategoryId, N'ул. Хлыновская', N'51', N'20' FROM dbo.Categories c WHERE c.CategoryName = N'Первая'
UNION ALL
SELECT N'Орлова', N'Н.', N'Н.', c.CategoryId, N'ул. Озерная', N'11', N'65' FROM dbo.Categories c WHERE c.CategoryName = N'Вторая'
UNION ALL
SELECT N'Романова', N'П.', N'Т.', c.CategoryId, N'ул. Володарского', N'5', N'183' FROM dbo.Categories c WHERE c.CategoryName = N'Первая'
UNION ALL
SELECT N'Хорошавина', N'О.', N'Ю.', c.CategoryId, N'ул. Богородская', N'59', N'2' FROM dbo.Categories c WHERE c.CategoryName = N'Вторая'
UNION ALL
SELECT N'Перминова', N'Ж.', N'А.', c.CategoryId, N'ул. Некрасова', N'10', N'33' FROM dbo.Categories c WHERE c.CategoryName = N'Первая'
UNION ALL
SELECT N'Комарова', N'С.', N'В.', c.CategoryId, N'ул. Вятская', N'18/1', N'11' FROM dbo.Categories c WHERE c.CategoryName = N'Вторая'
UNION ALL
SELECT N'Пушкова', N'Р.', N'О.', c.CategoryId, N'ул. Воровского', N'3', N'71' FROM dbo.Categories c WHERE c.CategoryName = N'Вторая'
UNION ALL
SELECT N'Гракова', N'У.', N'В.', c.CategoryId, N'ул. Мопра', N'123', N'3' FROM dbo.Categories c WHERE c.CategoryName = N'Высшая'
UNION ALL
SELECT N'Семанов', N'Ф.', N'О.', c.CategoryId, N'ул. Свободы', N'128', N'19' FROM dbo.Categories c WHERE c.CategoryName = N'Высшая';
GO

INSERT INTO dbo.StudyPlan (TeacherId, SubjectId)
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Гракова' AND s.SubjectName = N'Практикум по решению задач на ЭВМ'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Костина' AND s.SubjectName = N'Иностранный язык'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Орлова' AND s.SubjectName = N'Иностранный язык'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Романова' AND s.SubjectName = N'Иностранный язык'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Хорошавина' AND s.SubjectName = N'Иностранный язык'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Перминова' AND s.SubjectName = N'Информационные и коммуникационные технологии в образовании'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Комарова' AND s.SubjectName = N'Информационные и коммуникационные технологии в образовании'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Пушкова' AND s.SubjectName = N'Компьютерное моделирование'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Гракова' AND s.SubjectName = N'Методика обучения информатики'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Семанов' AND s.SubjectName = N'Методика обучения информатики'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Комарова' AND s.SubjectName = N'Практикум по решению задач на ЭВМ'
UNION ALL
SELECT t.TeacherId, s.SubjectId
FROM dbo.Teachers t CROSS JOIN dbo.Subjects s
WHERE t.LastName = N'Пушкова' AND s.SubjectName = N'Основы теории информации';
GO

INSERT INTO dbo.AppUsers (LoginName, PasswordPlain, RoleName)
VALUES (N'head', N'12345', N'HeadOfDepartment');
GO

CREATE OR ALTER VIEW dbo.vTeacherList
AS
SELECT
    t.TeacherId,
    t.LastName,
    t.FirstName,
    t.MiddleName,
    c.CategoryName,
    c.Salary,
    CONCAT(t.Street, N', д. ', t.House, N', кв. ', t.Apartment) AS AddressLine
FROM dbo.Teachers t
INNER JOIN dbo.Categories c ON c.CategoryId = t.CategoryId;
GO

CREATE OR ALTER VIEW dbo.vTeacherLoad
AS
SELECT
    sp.StudyPlanId,
    CONCAT(t.LastName, N' ', t.FirstName, N' ', t.MiddleName) AS FIO,
    s.SubjectName,
    cy.CycleCode,
    s.Hours
FROM dbo.StudyPlan sp
INNER JOIN dbo.Teachers t ON t.TeacherId = sp.TeacherId
INNER JOIN dbo.Subjects s ON s.SubjectId = sp.SubjectId
INNER JOIN dbo.Cycles cy ON cy.CycleId = s.CycleId;
GO
