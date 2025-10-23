
USE MYDB1;
#1
CREATE TABLE Contact_1 (
    ContactID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    ContactDate DATE
);

#2
CREATE TABLE Employee_1(
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    HireDate DATE
);

#3
CREATE TABLE ContactEmployee_5 (
    ContactEmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    ContactID INT,
    EmployeeID INT,
    FOREIGN KEY (ContactID) REFERENCES Contact_1(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee_1(EmployeeID)
);
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY AUTO_INCREMENT,
    CompanyName VARCHAR(100)
);

#4
UPDATE Employee_1
SET Phone = '215-555-8800'
WHERE FirstName = 'Lesley' AND LastName = 'Bland';

#5
UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE CompanyName = 'Urban Outfitters, Inc.';


#6
SELECT * FROM contact_1 WHERE ContactID = 1;


INSERT INTO contact_1 (ContactID, FirstName, LastName, Email, Phone, ContactDate)
VALUES (1, 'Dianne', 'Connor', 'dianne.connor@example.com', '9876543210', '2022-11-01');

SELECT * FROM employee_1 WHERE EmployeeID = 2;

INSERT INTO employee_1 (EmployeeID, FirstName, LastName, Email, Phone, HireDate)
VALUES (2, 'Jack', 'Lee', 'jack.lee@example.com', '9123456789', '2022-10-15');

INSERT INTO ContactEmployee_5 (ContactID, EmployeeID)
VALUES (1, 2);

DELETE FROM ContactEmployee_5
WHERE ContactEmployeeID = 5;

SELECT ce.ContactEmployeeID
FROM ContactEmployee_5 ce
JOIN Contact_1 c ON ce.ContactID = c.ContactID
JOIN Employee_1 e ON ce.EmployeeID = e.EmployeeID
WHERE c.FirstName = 'Dianne' AND c.LastName = 'Connor'
  AND e.FirstName = 'Jack' AND e.LastName = 'Lee';
  
#7 
ALTER TABLE Contact_1
ADD CompanyName VARCHAR(100);

UPDATE Contact_1
SET CompanyName = 'Urban Outfitters'
WHERE ContactID = 1;

SELECT e.FirstName, e.LastName
FROM ContactEmployee_5 ce
JOIN Contact_1 c ON ce.ContactID = c.ContactID
JOIN Employee_1 e ON ce.EmployeeID = e.EmployeeID
WHERE c.CompanyName = 'Urban Outfitters';

#8
SELECT * FROM Employee_1
WHERE FirstName LIKE 'J%';

#q-11
-- CREATE TABLE Employee (
--     EmployeeID INT PRIMARY KEY,
--     Name VARCHAR(50)
-- );












  
  






