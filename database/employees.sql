-- Employees table
CREATE TABLE Employees (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Role TEXT NOT NULL
);

-- Dummy employee records
INSERT INTO Employees (FirstName, LastName, Role) VALUES
('John', 'Doe', 'Software Engineer'),
('Jane', 'Smith', 'Project Manager'),
('Ali', 'Khan', 'UI/UX Designer'),
('Sara', 'Ahmed', 'QA Engineer'),
('Michael', 'Brown', 'DevOps Engineer');
