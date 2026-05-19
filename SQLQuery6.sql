DROP TABLE IF EXISTS IssueReport;
DROP TABLE IF EXISTS Rating;
DROP TABLE IF EXISTS Review;
DROP TABLE IF EXISTS Payment;
DROP TABLE IF EXISTS PaymentMethod;
DROP TABLE IF EXISTS BookingStatusHistory;
DROP TABLE IF EXISTS Booking;
DROP TABLE IF EXISTS TechnicianSchedule;
DROP TABLE IF EXISTS TechnicianService;
DROP TABLE IF EXISTS TechnicianSpecialization;
DROP TABLE IF EXISTS Service;
DROP TABLE IF EXISTS ServiceCategory;
DROP TABLE IF EXISTS Address;
DROP TABLE IF EXISTS Admin;
DROP TABLE IF EXISTS Technician;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Users;
GO

-- ===========================
-- USER TABLES
-- ===========================

CREATE TABLE Users (
    UserID INT IDENTITY PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(120) UNIQUE NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL,
    Phone VARCHAR(20),
    Role VARCHAR(20) CHECK (Role IN ('Customer','Technician','Admin')),
    CreatedAt DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);
CREATE TABLE Customer (
    CustomerID INT IDENTITY PRIMARY KEY,
    UserID INT NOT NULL,
    DefaultAddressID INT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Technician (
    TechnicianID INT IDENTITY PRIMARY KEY,
    UserID INT NOT NULL,
    ExperienceYears INT,
    BaseRate DECIMAL(10,2),
    IsVerified BIT DEFAULT 0,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Admin (
    AdminID INT IDENTITY PRIMARY KEY,
    UserID INT NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Address (
    AddressID INT IDENTITY PRIMARY KEY,
    UserID INT NOT NULL,
    City VARCHAR(50),
    Area VARCHAR(50),
    Street VARCHAR(100),
    BuildingNo VARCHAR(20),
    ApartmentNo VARCHAR(20),
    Notes VARCHAR(200),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

-- ===========================
-- SERVICE STRUCTURE
-- ===========================

CREATE TABLE ServiceCategory (
    CategoryID INT IDENTITY PRIMARY KEY,
    CategoryName VARCHAR(100),
    Description VARCHAR(200)
);

CREATE TABLE Service (
    ServiceID INT IDENTITY PRIMARY KEY,
    CategoryID INT,
    ServiceName VARCHAR(100),
    Description VARCHAR(200),
    BasePrice DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES ServiceCategory(CategoryID)
);

CREATE TABLE TechnicianSpecialization (
    SpecializationID INT IDENTITY PRIMARY KEY,
    TechnicianID INT,
    CategoryID INT,
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID),
    FOREIGN KEY (CategoryID) REFERENCES ServiceCategory(CategoryID)
);

CREATE TABLE TechnicianService (
    TechnicianID INT,
    ServiceID INT,
    PriceOverride DECIMAL(10,2),
    PRIMARY KEY (TechnicianID, ServiceID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID)
);

CREATE TABLE TechnicianSchedule (
    ScheduleID INT IDENTITY PRIMARY KEY,
    TechnicianID INT,
    AvailableFrom DATETIME,
    AvailableTo DATETIME,
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID)
);

-- ===========================
-- BOOKING
-- ===========================

CREATE TABLE Booking (
    BookingID INT IDENTITY PRIMARY KEY,
    CustomerID INT,
    TechnicianID INT,
    ServiceID INT,
    AddressID INT,
    BookingDate DATETIME DEFAULT GETDATE(),
    ScheduledTime DATETIME,
    TotalPrice DECIMAL(10,2),
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID),
    FOREIGN KEY (ServiceID) REFERENCES Service(ServiceID),
    FOREIGN KEY (AddressID) REFERENCES Address(AddressID)
);

CREATE TABLE BookingStatusHistory (
    StatusHistoryID INT IDENTITY PRIMARY KEY,
    BookingID INT,
    Status VARCHAR(50),
    Timestamp DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);

-- ===========================
-- PAYMENT
-- ===========================

CREATE TABLE PaymentMethod (
    PaymentMethodID INT IDENTITY PRIMARY KEY,
    MethodName VARCHAR(50)
);

CREATE TABLE Payment (
    PaymentID INT IDENTITY PRIMARY KEY,
    BookingID INT,
    PaymentMethodID INT,
    Amount DECIMAL(10,2),
    PaidAt DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID),
    FOREIGN KEY (PaymentMethodID) REFERENCES PaymentMethod(PaymentMethodID)
);

-- ===========================
-- REVIEWS & RATINGS
-- ===========================

CREATE TABLE Review (
    ReviewID INT IDENTITY PRIMARY KEY,
    BookingID INT,
    CustomerID INT,
    ReviewText VARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Rating (
    RatingID INT IDENTITY PRIMARY KEY,
    BookingID INT,
    CustomerID INT,
    Score INT CHECK (Score BETWEEN 1 AND 5),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- ===========================
-- ISSUE REPORT
-- ===========================

CREATE TABLE IssueReport (
    IssueID INT IDENTITY PRIMARY KEY,
    BookingID INT,
    TechnicianID INT,
    Description VARCHAR(255),
    CreatedAt DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID)
);
