-- Users (10 rows)
INSERT INTO Users (FullName, Email, PasswordHash, Phone, Role) VALUES
('Yusif Abuzeid', 'yusif1@gmail.com', 'pass', '01000000001', 'Customer'),
('Aly Eldin', 'aly1@gmail.com', 'pass', '01000000002', 'Customer'),
('Omar Khaled', 'omar1@gmail.com', 'pass', '01000000003', 'Customer'),
('Sara Ahmed', 'sara1@gmail.com', 'pass', '01000000004', 'Customer'),
('Mona Tarek', 'mona1@gmail.com', 'pass', '01000000005', 'Customer'),
('Tech One', 'tech1@gmail.com', 'pass', '01000000006', 'Technician'),
('Tech Two', 'tech2@gmail.com', 'pass', '01000000007', 'Technician'),
('Tech Three', 'tech3@gmail.com', 'pass', '01000000008', 'Technician'),
('Admin One', 'admin1@gmail.com', 'pass', '01000000009', 'Admin'),
('Admin Two', 'admin2@gmail.com', 'pass', '01000000010', 'Admin');

-- Customer (10 rows)
INSERT INTO Customer (UserID) VALUES
(1),(2),(3),(4),(5),(1),(2),(3),(4),(5);

-- Technician (10 rows)
INSERT INTO Technician (UserID, ExperienceYears, BaseRate, IsVerified) VALUES
(6,3,150,1),(7,4,160,1),(8,2,120,0),
(6,5,200,1),(7,1,100,0),(8,3,130,1),
(6,7,230,1),(7,6,210,1),(8,4,150,1),(6,2,110,0);

-- Admin (10 rows)
INSERT INTO Admin (UserID) VALUES
(9),(10),(9),(10),(9),(10),(9),(10),(9),(10);

-- Address (10 rows)
INSERT INTO Address (UserID, City, Area, Street, BuildingNo, ApartmentNo) VALUES
(1,'Cairo','Nasr City','Abbas',10,'5A'),
(2,'Giza','Dokki','Tahrir',22,'3B'),
(3,'Cairo','Heliopolis','Nozha',5,'2C'),
(4,'Alex','Stanley','Sea Rd',7,'4D'),
(5,'Cairo','Maadi','Street 9',15,'1A'),
(1,'Giza','Haram','Faisal',100,'7C'),
(2,'Cairo','Zamalek','26 July',55,'9D'),
(3,'Giza','Mohandseen','Gamaet Dewal',33,'2B'),
(4,'Alex','Sidi Bishr','Corniche',77,'12F'),
(5,'Cairo','Garden City','Kasr El Ainy',8,'3C');

-- ServiceCategory (10 rows)
INSERT INTO ServiceCategory (CategoryName, Description) VALUES
('Electricity','Electrical work'),
('Plumbing','Water & pipes'),
('Painting','Wall painting'),
('AC Repair','Air conditioning'),
('Carpentry','Wood repairs'),
('Cleaning','House cleaning'),
('Internet','Network fixing'),
('Satellite','Receiver installation'),
('Mechanic','Small repairs'),
('Flooring','Tiles & marble');

-- Service (10 rows)
INSERT INTO Service (CategoryID, ServiceName, Description, BasePrice) VALUES
(1,'Fix Light','Light issues',100),
(1,'Install Switch','Switch install',120),
(2,'Fix Leak','Leak repair',200),
(2,'Install Sink','Sink install',350),
(3,'Wall Painting','Painting',500),
(4,'Gas Refill','AC gas refill',300),
(5,'Door Repair','Wood door fixing',250),
(6,'Deep Cleaning','Full cleaning',600),
(7,'WiFi Fix','Internet issues',150),
(8,'Install Dish','Satellite dish',400);

-- TechnicianSpecialization (10 rows)
INSERT INTO TechnicianSpecialization (TechnicianID, CategoryID) VALUES
(1,1),(1,2),(1,3),(2,1),(2,4),
(2,5),(3,6),(3,7),(3,8),(1,4);

-- TechnicianService (10 rows)
INSERT INTO TechnicianService (TechnicianID, ServiceID, PriceOverride) VALUES
(1,1,110),(1,2,130),(1,3,210),(2,4,360),(2,5,520),
(3,6,310),(3,7,260),(3,8,650),(1,9,180),(2,10,420);

-- TechnicianSchedule (10 rows)
INSERT INTO TechnicianSchedule (TechnicianID, AvailableFrom, AvailableTo) VALUES
(1,'2025-12-20 09:00','2025-12-20 17:00'),
(2,'2025-12-20 10:00','2025-12-20 18:00'),
(3,'2025-12-21 08:00','2025-12-21 16:00'),
(1,'2025-12-22 09:00','2025-12-22 17:00'),
(2,'2025-12-22 10:00','2025-12-22 18:00'),
(3,'2025-12-23 08:00','2025-12-23 16:00'),
(1,'2025-12-24 09:00','2025-12-24 17:00'),
(2,'2025-12-24 10:00','2025-12-24 18:00'),
(3,'2025-12-25 08:00','2025-12-25 16:00'),
(1,'2025-12-26 09:00','2025-12-26 17:00');

-- Booking (10 rows)
INSERT INTO Booking (CustomerID, TechnicianID, ServiceID, AddressID, ScheduledTime, TotalPrice, Status) VALUES
(1,1,1,1,'2025-12-22 10:00',110,'Pending'),
(2,2,3,2,'2025-12-22 14:00',220,'Completed'),
(3,1,2,3,'2025-12-23 09:00',130,'Pending'),
(4,3,6,4,'2025-12-24 11:00',310,'Cancelled'),
(5,2,4,5,'2025-12-25 12:00',360,'Completed'),
(1,1,9,6,'2025-12-26 13:00',180,'Pending'),
(2,3,8,7,'2025-12-27 10:00',650,'Completed'),
(3,2,10,8,'2025-12-28 09:30',420,'Pending'),
(4,1,5,9,'2025-12-29 17:00',500,'Completed'),
(5,3,7,10,'2025-12-30 15:00',260,'Pending');

-- BookingStatusHistory (10 rows)
INSERT INTO BookingStatusHistory (BookingID, Status) VALUES
(1,'Pending'),(2,'Completed'),(3,'Pending'),
(4,'Cancelled'),(5,'Completed'),(6,'Pending'),
(7,'Completed'),(8,'Pending'),(9,'Completed'),(10,'Pending');

-- PaymentMethod (10 rows)
INSERT INTO PaymentMethod (MethodName) VALUES
('Cash'),('Card'),('Wallet'),('Bank Transfer'),('Apple Pay'),
('Fawry'),('Vodafone Cash'),('Meeza'),('Visa'),('Mastercard');

-- Payment (10 rows)
INSERT INTO Payment (BookingID, PaymentMethodID, Amount, Status) VALUES
(1,1,110,'Pending'),(2,2,220,'Paid'),(3,3,130,'Pending'),
(4,4,310,'Failed'),(5,5,360,'Paid'),(6,6,180,'Pending'),
(7,7,650,'Paid'),(8,8,420,'Pending'),(9,9,500,'Paid'),(10,10,260,'Pending');

-- Review (10 rows)
INSERT INTO Review (BookingID, CustomerID, ReviewText) VALUES
(1,1,'Good'),
(2,2,'Excellent'),
(3,3,'Average'),
(4,4,'Bad'),
(5,5,'Perfect'),
(6,1,'Normal'),
(7,2,'Great job'),
(8,3,'Could be better'),
(9,4,'Amazing'),
(10,5,'Not satisfied');

-- Rating (10 rows)
INSERT INTO Rating (BookingID, CustomerID, Score) VALUES
(1,1,4),(2,2,5),(3,3,3),(4,4,1),(5,5,5),
(6,1,3),(7,2,5),(8,3,2),(9,4,5),(10,5,4);

-- IssueReport (10 rows)
INSERT INTO IssueReport (BookingID, TechnicianID, Description, Status) VALUES
(1,1,'Delay','Open'),
(2,2,'Issue Returned','Closed'),
(3,1,'Low quality','Open'),
(4,3,'Did not show','Closed'),
(5,2,'Late arrival','Open'),
(6,1,'Wrong tools','Closed'),
(7,3,'Good but slow','Open'),
(8,2,'High price','Closed'),
(9,1,'Clean work','Open'),
(10,3,'Good job','Closed');
