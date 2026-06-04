CREATE DATABASE TrafficViolationDB;
GO

USE TrafficViolationDB;
GO

-- 1. Bảng Users (Người dùng)
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Role VARCHAR(20) NOT NULL CHECK (Role IN ('Citizen', 'TrafficPolice', 'Admin')),
    Phone VARCHAR(15) NOT NULL,
    Address NVARCHAR(MAX)
);

-- 2. Bảng Vehicles (Phương tiện)
CREATE TABLE Vehicles (
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber VARCHAR(15) NOT NULL UNIQUE,
    OwnerID INT NOT NULL,
    Brand NVARCHAR(50),
    Model NVARCHAR(50),
    ManufactureYear INT,
    FOREIGN KEY (OwnerID) REFERENCES Users(UserID)
);

-- 3. Bảng Reports (Phản ánh vi phạm giao thông)
CREATE TABLE Reports (
    ReportID INT IDENTITY(1,1) PRIMARY KEY,
    ReporterID INT NOT NULL,
    ViolationType NVARCHAR(50) NOT NULL,
    Description NVARCHAR(MAX) NOT NULL,
    PlateNumber VARCHAR(15) NOT NULL,
    ImageURL VARCHAR(MAX),
    VideoURL VARCHAR(MAX),
    Location NVARCHAR(255) NOT NULL,
    ReportDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(20) DEFAULT 'Pending' CHECK (Status IN ('Pending', 'Approved', 'Rejected')),
    ProcessedBy INT,
    FOREIGN KEY (ReporterID) REFERENCES Users(UserID),
    FOREIGN KEY (ProcessedBy) REFERENCES Users(UserID),
    FOREIGN KEY (PlateNumber) REFERENCES Vehicles(PlateNumber)
);

-- 4. Bảng Violations (Vi phạm giao thông)
CREATE TABLE Violations (
    ViolationID INT IDENTITY(1,1) PRIMARY KEY,
    ReportID INT NOT NULL,
    PlateNumber VARCHAR(15) NOT NULL,
    ViolatorID INT,
    FineAmount DECIMAL(10,2) NOT NULL,
    FineDate DATETIME DEFAULT GETDATE(),
    PaidStatus BIT DEFAULT 0,
    FOREIGN KEY (ReportID) REFERENCES Reports(ReportID),
    FOREIGN KEY (PlateNumber) REFERENCES Vehicles(PlateNumber),
    FOREIGN KEY (ViolatorID) REFERENCES Users(UserID)
);

-- 5. Bảng Notifications (Thông báo)
CREATE TABLE Notifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    PlateNumber VARCHAR(15),
    SentDate DATETIME DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (PlateNumber) REFERENCES Vehicles(PlateNumber)
);

USE TrafficViolationDB;
GO
