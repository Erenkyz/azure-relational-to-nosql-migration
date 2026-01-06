-- Members 
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100),
    Phone NVARCHAR(20),
    JoinDate DATE
);

-- Books 
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title NVARCHAR(200),
    Author NVARCHAR(100),
    ISBN NVARCHAR(20),
    Category NVARCHAR(50),
    AvailableCopies INT
);

-- Loans 
CREATE TABLE Loans (
    LoanID NVARCHAR(10) PRIMARY KEY,
    MemberID INT,
    LoanDate DATE,
    DueDate DATE,
    ReturnDate DATE NULL,
    Status NVARCHAR(20),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- LoanItems 
CREATE TABLE LoanItems (
    LoanItemID INT PRIMARY KEY,
    LoanID NVARCHAR(10),
    BookID INT,
    Quantity INT,
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);