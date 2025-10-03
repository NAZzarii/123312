CREATE DATABASE Academy;
GO
USE Academy;
GO


CREATE TABLE Curators (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL
);


CREATE TABLE Faculties (
    Id INT IDENTITY PRIMARY KEY,
    Financing MONEY NOT NULL CHECK(Financing >= 0) DEFAULT 0,
    Name NVARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Departments (
    Id INT IDENTITY PRIMARY KEY,
    Financing MONEY NOT NULL CHECK(Financing >= 0) DEFAULT 0,
    Name NVARCHAR(100) NOT NULL UNIQUE,
    FacultyId INT NOT NULL FOREIGN KEY REFERENCES Faculties(Id)
);


CREATE TABLE Groups (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE,
    Year INT NOT NULL CHECK(Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL FOREIGN KEY REFERENCES Departments(Id)
);


CREATE TABLE GroupsCurators (
    Id INT IDENTITY PRIMARY KEY,
    CuratorId INT NOT NULL FOREIGN KEY REFERENCES Curators(Id),
    GroupId INT NOT NULL FOREIGN KEY REFERENCES Groups(Id)
);


CREATE TABLE Teachers (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL,
    Surname NVARCHAR(MAX) NOT NULL,
    Salary MONEY NOT NULL CHECK(Salary > 0)
);


CREATE TABLE Subjects (
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Lectures (
    Id INT IDENTITY PRIMARY KEY,
    LectureRoom NVARCHAR(MAX) NOT NULL,
    SubjectId INT NOT NULL FOREIGN KEY REFERENCES Subjects(Id),
    TeacherId INT NOT NULL FOREIGN KEY REFERENCES Teachers(Id)
);


CREATE TABLE GroupsLectures (
    Id INT IDENTITY PRIMARY KEY,
    GroupId INT NOT NULL FOREIGN KEY REFERENCES Groups(Id),
    LectureId INT NOT NULL FOREIGN KEY REFERENCES Lectures(Id)
);


SELECT Teachers.Surname, Groups.Name
FROM Teachers, Groups;


SELECT Faculties.Name
FROM Faculties, Departments
WHERE Faculties.Id = Departments.FacultyId
GROUP BY Faculties.Name, Faculties.Financing
HAVING SUM(Departments.Financing) > Faculties.Financing;


SELECT Curators.Surname, Groups.Name
FROM GroupsCurators, Curators, Groups
WHERE GroupsCurators.CuratorId = Curators.Id
AND GroupsCurators.GroupId = Groups.Id;


SELECT Teachers.Surname
FROM Teachers, Lectures, GroupsLectures, Groups
WHERE Teachers.Id = Lectures.TeacherId
AND Lectures.Id = GroupsLectures.LectureId
AND GroupsLectures.GroupId = Groups.Id
AND Groups.Name = 'P107';


SELECT Teachers.Surname, Faculties.Name
FROM Teachers, Lectures, GroupsLectures, Groups, Departments, Faculties
WHERE Teachers.Id = Lectures.TeacherId
AND Lectures.Id = GroupsLectures.LectureId
AND GroupsLectures.GroupId = Groups.Id
AND Groups.DepartmentId = Departments.Id
AND Departments.FacultyId = Faculties.Id;


SELECT Departments.Name, Groups.Name
FROM Departments, Groups
WHERE Departments.Id = Groups.DepartmentId;


SELECT Subjects.Name
FROM Subjects, Lectures, Teachers
WHERE Subjects.Id = Lectures.SubjectId
AND Teachers.Id = Lectures.TeacherId
AND Teachers.Name = 'Samantha'
AND Teachers.Surname = 'Adams';

SELECT Departments.Name
FROM Departments, Groups, GroupsLectures, Lectures, Subjects
WHERE Departments.Id = Groups.DepartmentId
AND Groups.Id = GroupsLectures.GroupId
AND GroupsLectures.LectureId = Lectures.Id
AND Lectures.SubjectId = Subjects.Id
AND Subjects.Name = N'Теорія баз даних';


SELECT Groups.Name
FROM Groups, Departments, Faculties
WHERE Groups.DepartmentId = Departments.Id
AND Departments.FacultyId = Faculties.Id
AND Faculties.Name = N'Комп''ютерні науки';

SELECT Groups.Name, Faculties.Name
FROM Groups, Departments, Faculties
WHERE Groups.DepartmentId = Departments.Id
AND Departments.FacultyId = Faculties.Id
AND Groups.Year = 5;


SELECT Teachers.Surname, Subjects.Name, Groups.Name
FROM Teachers, Subjects, Lectures, GroupsLectures, Groups
WHERE Teachers.Id = Lectures.TeacherId
AND Subjects.Id = Lectures.SubjectId
AND Lectures.Id = GroupsLectures.LectureId
AND GroupsLectures.GroupId = Groups.Id
AND Lectures.LectureRoom = 'B103';
