Create the Students table
CREATE TABLE Students (
    StudentID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Email TEXT UNIQUE,
    Phone TEXT,
    Age INTEGER DEFAULT 18
);
 Insert students with all details
INSERT INTO Students (StudentID, FirstName, LastName, Email, Phone, Age)
VALUES (1, 'Amit', 'Sharma', 'amit.sharma@example.com', '9876543210', 20);

Insert a student with NULL Phone (missing value)
INSERT INTO Students (StudentID, FirstName, LastName, Email, Phone, Age)
VALUES (2, 'Nisha', 'Verma', 'nisha.verma@example.com', NULL, 19);

Insert a student with default age (no age given)
INSERT INTO Students (StudentID, FirstName, LastName, Email, Phone)
VALUES (3, 'Raj', 'Mehta', 'raj.mehta@example.com', '8765432109');

Insert a student with NULL Email and Phone
INSERT INTO Students (StudentID, FirstName, LastName, Email, Phone, Age)
VALUES (4, 'Sita', 'Yadav', NULL, NULL, 22);


Update Raj's age to 21
UPDATE Students
SET Age = 21
WHERE FirstName = 'Raj' AND LastName = 'Mehta';

Update Sita's email (previously NULL)
UPDATE Students
SET Email = 'sita.yadav@example.com'
WHERE StudentID = 4;

Add phone number for Nisha (previously NULL)
UPDATE Students
SET Phone = '9000000001'
WHERE StudentID = 2;
Delete student with missing email (before it was updated)

DELETE FROM Students
WHERE Email IS NULL;

Delete student who is older than 21
DELETE FROM Students
WHERE Age > 21;
