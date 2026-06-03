-- 1. Company
CREATE TABLE Company (
    CompanyID INT PRIMARY KEY,
    CompanyName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10)
);

-- 2. Contact
CREATE TABLE Contact (
    ContactID INT PRIMARY KEY,
    CompanyID INT,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Street VARCHAR(45),
    City VARCHAR(45),
    State VARCHAR(2),
    Zip VARCHAR(10),
    IsMain BOOLEAN,
    Email VARCHAR(45),
    Phone VARCHAR(12),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);

-- 3. Employee
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(45),
    LastName VARCHAR(45),
    Salary DECIMAL(10,2),
    HireDate DATE,
    JobTitle VARCHAR(25),
    Email VARCHAR(45),
    Phone VARCHAR(12)
);

-- 4. ContactEmployee
CREATE TABLE ContactEmployee (
    ContactEmployeeID INT PRIMARY KEY,
    ContactID INT,
    EmployeeID INT,
    ContactDate DATE,
    Description VARCHAR(100),
    FOREIGN KEY (ContactID) REFERENCES Contact(ContactID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

INSERT INTO Company
(CompanyID, CompanyName, Street, City, State, Zip)
VALUES
(1, 'Toll Brothers', '123 Main St', 'Philadelphia', 'PA', '19101'),
(2, 'Urban Outfitters, Inc.', '500 Market St', 'Philadelphia', 'PA', '19106'),
(3, 'Apple Inc.', '1 Apple Park Way', 'Cupertino', 'CA', '95014'),
(4, 'Microsoft Corp.', '1 Microsoft Way', 'Redmond', 'WA', '98052'),
(5, 'Google LLC', '1600 Amphitheatre Pkwy', 'Mountain View', 'CA', '94043');

INSERT INTO Contact
(ContactID, CompanyID, FirstName, LastName, Street, City, State, Zip, IsMain, Email, Phone)
VALUES
(1, 1, 'Dianne', 'Connor', '101 Oak St', 'Philadelphia', 'PA', '19101', TRUE, 'dianne@toll.com', '215-555-1111'),
(2, 2, 'Sarah', 'Smith', '202 Pine St', 'Philadelphia', 'PA', '19106', TRUE, 'sarah@urban.com', '215-555-2222'),
(3, 3, 'John', 'Miller', '303 Elm St', 'Cupertino', 'CA', '95014', TRUE, 'john@apple.com', '408-555-3333'),
(4, 4, 'Emma', 'Wilson', '404 Cedar St', 'Redmond', 'WA', '98052', FALSE, 'emma@microsoft.com', '425-555-4444'),
(5, 5, 'David', 'Brown', '505 Maple St', 'Mountain View', 'CA', '94043', TRUE, 'david@google.com', '650-555-5555');

INSERT INTO Employee
(EmployeeID, FirstName, LastName, Salary, HireDate, JobTitle, Email, Phone)
VALUES
(1, 'Jack', 'Lee', 55000.00, '2020-01-15', 'Sales Rep', 'jack@marketco.com', '215-555-1001'),
(2, 'Lesley', 'Bland', 60000.00, '2019-05-20', 'Manager', 'lesley@marketco.com', '215-555-1002'),
(3, 'Robert', 'King', 52000.00, '2021-03-10', 'Analyst', 'robert@marketco.com', '215-555-1003'),
(4, 'Sophia', 'Taylor', 58000.00, '2022-07-01', 'Consultant', 'sophia@marketco.com', '215-555-1004'),
(5, 'James', 'Walker', 62000.00, '2018-11-12', 'Director', 'james@marketco.com', '215-555-1005');

INSERT INTO ContactEmployee
(ContactEmployeeID, ContactID, EmployeeID, ContactDate, Description)
VALUES
(1, 1, 1, '2024-01-10', 'Initial meeting'),
(2, 1, 2, '2024-02-05', 'Project discussion'),
(3, 2, 3, '2024-02-15', 'Sales presentation'),
(4, 3, 4, '2024-03-01', 'Requirement gathering'),
(5, 4, 5, '2024-03-12', 'Contract negotiation'),
(6, 5, 1, '2024-04-01', 'Follow-up call');

SELECT * FROM Company;
SELECT * FROM Contact;
SELECT * FROM Employee;
SELECT * FROM ContactEmployee;

-- 4) Change Lesley Bland's phone number
UPDATE Employee
SET Phone = '215-555-8800'
WHERE employeeid = 2;

-- 5) Change company name
UPDATE Company
SET CompanyName = 'Urban Outfitters'
WHERE Companyid = 2;

-- 6) Remove Dianne Connor's contact event with Jack Lee
DELETE ce
FROM ContactEmployee ce
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Employee e ON ce.EmployeeID = e.EmployeeID
WHERE c.FirstName = 'Dianne'
  AND c.LastName = 'Connor'
  AND e.FirstName = 'Jack'
  AND e.LastName = 'Lee';
  
  SELECT e.FirstName, e.LastName
FROM Employee e
JOIN ContactEmployee ce ON e.EmployeeID = ce.EmployeeID
JOIN Contact c ON ce.ContactID = c.ContactID
JOIN Company co ON c.CompanyID = co.CompanyID
WHERE co.CompanyName = 'Toll Brothers';



