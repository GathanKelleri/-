IF DB_ID(N'KafedraDB') IS NULL
BEGIN
    CREATE DATABASE KafedraDB;
END
GO

USE KafedraDB;
GO

IF OBJECT_ID(N'dbo.StudyPlan', N'U') IS NOT NULL DROP TABLE dbo.StudyPlan;
IF OBJECT_ID(N'dbo.Subjects', N'U') IS NOT NULL DROP TABLE dbo.Subjects;
IF OBJECT_ID(N'dbo.Teachers', N'U') IS NOT NULL DROP TABLE dbo.Teachers;
IF OBJECT_ID(N'dbo.Categories', N'U') IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID(N'dbo.Cycles', N'U') IS NOT NULL DROP TABLE dbo.Cycles;
IF OBJECT_ID(N'dbo.AppUsers', N'U') IS NOT NULL DROP TABLE dbo.AppUsers;
GO

CREATE TABLE dbo.Categories
(
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(50) NOT NULL UNIQUE,
    Salary DECIMAL(10,2) NOT NULL CHECK (Salary > 0)
);
GO

CREATE TABLE dbo.Cycles
(
    CycleId INT IDENTITY(1,1) PRIMARY KEY,
    CycleCode NVARCHAR(20) NOT NULL UNIQUE
);
GO

CREATE TABLE dbo.Subjects
(
    SubjectId INT IDENTITY(1,1) PRIMARY KEY,
    SubjectName NVARCHAR(200) NOT NULL UNIQUE,
    CycleId INT NOT NULL,
    Hours INT NOT NULL CHECK (Hours > 0),
    CONSTRAINT FK_Subjects_Cycle FOREIGN KEY (CycleId) REFERENCES dbo.Cycles(CycleId)
);
GO

CREATE TABLE dbo.Teachers
(
    TeacherId INT IDENTITY(1,1) PRIMARY KEY,
    LastName NVARCHAR(100) NOT NULL,
    FirstName NVARCHAR(100) NOT NULL,
    MiddleName NVARCHAR(100) NOT NULL,
    CategoryId INT NOT NULL,
    Street NVARCHAR(150) NOT NULL,
    House NVARCHAR(20) NOT NULL,
    Apartment NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Teachers_Categories FOREIGN KEY (CategoryId) REFERENCES dbo.Categories(CategoryId),
    CONSTRAINT UQ_TeacherFullName UNIQUE (LastName, FirstName, MiddleName)
);
GO

CREATE TABLE dbo.StudyPlan
(
    StudyPlanId INT IDENTITY(1,1) PRIMARY KEY,
    TeacherId INT NOT NULL,
    SubjectId INT NOT NULL,
    CONSTRAINT FK_StudyPlan_Teacher FOREIGN KEY (TeacherId) REFERENCES dbo.Teachers(TeacherId),
    CONSTRAINT FK_StudyPlan_Subject FOREIGN KEY (SubjectId) REFERENCES dbo.Subjects(SubjectId),
    CONSTRAINT UQ_StudyPlan UNIQUE (TeacherId, SubjectId)
);
GO

CREATE TABLE dbo.AppUsers
(
    AppUserId INT IDENTITY(1,1) PRIMARY KEY,
    LoginName NVARCHAR(50) NOT NULL UNIQUE,
    PasswordPlain NVARCHAR(100) NOT NULL,
    RoleName NVARCHAR(30) NOT NULL
        CHECK (RoleName IN (N'HeadOfDepartment'))
);
GO
