-- Simple SELECT + WHERE
SELECT * FROM Technician WHERE ExperienceYears > 3;

SELECT c.CustomerID, u.FullName
FROM Customer c
JOIN Users u ON c.UserID = u.UserID
WHERE u.IsActive = 1;

SELECT * FROM Booking WHERE Status = 'Pending';
SELECT * FROM Payment WHERE Amount > 300;
SELECT ServiceName, BasePrice FROM Service WHERE BasePrice > 250;

-- LIKE
SELECT FullName FROM Users WHERE FullName LIKE 'A%';
SELECT ServiceName FROM Service WHERE ServiceName LIKE '%Fix%';
SELECT * FROM Address WHERE Street LIKE '%St%';
SELECT * FROM Review WHERE ReviewText LIKE '%good%';
SELECT * FROM Users WHERE Email LIKE '%@gmail.com';

-- ORDER BY
SELECT * FROM Technician ORDER BY ExperienceYears DESC;
SELECT ServiceName, BasePrice FROM Service ORDER BY BasePrice ASC;
SELECT * FROM Booking ORDER BY BookingDate DESC;
SELECT u.FullName
FROM Users u
JOIN Customer c ON u.UserID = c.UserID
ORDER BY u.FullName ASC;
SELECT * FROM Payment ORDER BY Amount DESC;

-- JOINS
SELECT b.BookingID, u1.FullName AS CustomerName, u2.FullName AS TechnicianName, b.Status
FROM Booking b
JOIN Customer c ON b.CustomerID = c.CustomerID
JOIN Users u1 ON c.UserID = u1.UserID
JOIN Technician t ON b.TechnicianID = t.TechnicianID
JOIN Users u2 ON t.UserID = u2.UserID;

SELECT s.ServiceName, sc.CategoryName
FROM Service s
JOIN ServiceCategory sc ON s.CategoryID = sc.CategoryID;

SELECT u.FullName AS Technician, s.ServiceName, ts.PriceOverride
FROM TechnicianService ts
JOIN Technician t ON ts.TechnicianID = t.TechnicianID
JOIN Users u ON t.UserID = u.UserID
JOIN Service s ON ts.ServiceID = s.ServiceID;

SELECT b.BookingID, u.FullName, a.City, a.Street
FROM Booking b
JOIN Customer c ON b.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
JOIN Address a ON b.AddressID = a.AddressID;

SELECT p.PaymentID, p.Amount, p.Status, b.BookingID, u.FullName
FROM Payment p
JOIN Booking b ON p.BookingID = b.BookingID
JOIN Customer c ON b.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID;

-- Aggregate functions
SELECT COUNT(*) AS TotalCustomers FROM Customer;

SELECT TechnicianID, COUNT(*) AS TotalBookings
FROM Booking
GROUP BY TechnicianID;

SELECT AVG(BasePrice) AS AvgServicePrice FROM Service;

SELECT SUM(Amount) AS TotalRevenue
FROM Payment
WHERE Status = 'Paid';

SELECT MAX(BasePrice) AS HighestServicePrice
FROM Service;

-- GROUP BY + HAVING
SELECT TechnicianID, COUNT(*) AS BookingCount
FROM Booking
GROUP BY TechnicianID
HAVING COUNT(*) > 1;

SELECT ServiceID, COUNT(*) AS TimesBooked
FROM Booking
GROUP BY ServiceID
HAVING COUNT(*) > 1;

-- SUBQUERIES
SELECT FullName
FROM Users
WHERE UserID IN (
    SELECT UserID FROM Customer
    WHERE CustomerID IN (SELECT CustomerID FROM Booking)
);

SELECT TechnicianID
FROM Technician
WHERE TechnicianID NOT IN (SELECT TechnicianID FROM IssueReport);

SELECT ServiceName, BasePrice
FROM Service
WHERE BasePrice > (
    SELECT AVG(BasePrice) FROM Service
);
