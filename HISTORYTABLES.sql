USE FitnessCentreDB;
GO

CREATE TABLE dbo.PriceHistory
(
    PriceHistoryID INT IDENTITY(1,1) NOT NULL PRIMARY KEY CLUSTERED,
    ServiceID INT NULL,
    MembershipID INT NULL,
    OldPrice DECIMAL(10,2) NULL,
    NewPrice DECIMAL(10,2) NOT NULL,
    ChangeDate DATETIME2 NOT NULL,
    ChangeReason NVARCHAR(300) NULL,

    CONSTRAINT FK_PriceHistory_Services
        FOREIGN KEY (ServiceID)
        REFERENCES dbo.Services(ServiceID),

    CONSTRAINT FK_PriceHistory_Memberships
        FOREIGN KEY (MembershipID)
        REFERENCES dbo.Memberships(MembershipID),

    CONSTRAINT CK_PriceHistory_Target
        CHECK (
            (ServiceID IS NOT NULL AND MembershipID IS NULL)
            OR
            (ServiceID IS NULL AND MembershipID IS NOT NULL)
        )
);
GO

ALTER TABLE dbo.PriceHistory ADD
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
    CONSTRAINT DF_PriceHistory_ValidFrom
    DEFAULT SYSUTCDATETIME(),

ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
    CONSTRAINT DF_PriceHistory_ValidTo
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),

PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);
GO

ALTER TABLE dbo.PriceHistory
SET (SYSTEM_VERSIONING = ON
    (HISTORY_TABLE = dbo.PriceHistory_History));
GO

CREATE TABLE dbo.EmployeeHistory
(
    EmployeeHistoryID INT IDENTITY(1,1) NOT NULL PRIMARY KEY CLUSTERED,
    EmployeeID INT NOT NULL,
    PositionID INT NOT NULL,
    HireDate DATE NOT NULL,
    DismissalDate DATE NULL,
    DismissalReason NVARCHAR(300) NULL,

    CONSTRAINT FK_EmployeeHistory_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES dbo.Employees(EmployeeID),

    CONSTRAINT FK_EmployeeHistory_Positions
        FOREIGN KEY (PositionID)
        REFERENCES dbo.Positions(PositionID)
);
GO

ALTER TABLE dbo.EmployeeHistory ADD
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
    CONSTRAINT DF_EmployeeHistory_ValidFrom
    DEFAULT SYSUTCDATETIME(),

ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
    CONSTRAINT DF_EmployeeHistory_ValidTo
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),

PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);
GO

ALTER TABLE dbo.EmployeeHistory
SET (SYSTEM_VERSIONING = ON
    (HISTORY_TABLE = dbo.EmployeeHistory_History));
GO

CREATE TABLE dbo.PaymentReceipts
(
    ReceiptID INT IDENTITY(1,1) NOT NULL PRIMARY KEY CLUSTERED,
    PaymentID INT NOT NULL,
    ReceiptNumber NVARCHAR(50) NOT NULL,
    PaymentDate DATETIME2 NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod NVARCHAR(50) NOT NULL,

    CONSTRAINT FK_PaymentReceipts_Payment
        FOREIGN KEY (PaymentID)
        REFERENCES dbo.Payment(PaymentID)
);
GO

ALTER TABLE dbo.PaymentReceipts ADD
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
    CONSTRAINT DF_PaymentReceipts_ValidFrom
    DEFAULT SYSUTCDATETIME(),

ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
    CONSTRAINT DF_PaymentReceipts_ValidTo
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),

PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);
GO

ALTER TABLE dbo.PaymentReceipts
SET (SYSTEM_VERSIONING = ON
    (HISTORY_TABLE = dbo.PaymentReceipts_History));
GO

CREATE TABLE dbo.EquipmentHistory
(
    EquipmentHistoryID INT IDENTITY(1,1) NOT NULL PRIMARY KEY CLUSTERED,
    SportHallID INT NOT NULL,
    EquipmentName NVARCHAR(150) NOT NULL,
    OperationType NVARCHAR(50) NOT NULL,
    OperationDate DATE NOT NULL,
    Cost DECIMAL(10,2) NOT NULL,
    Description NVARCHAR(400) NULL,

    CONSTRAINT FK_EquipmentHistory_SportHalls
        FOREIGN KEY (SportHallID)
        REFERENCES dbo.SportHalls(SportHallID)
);
GO

ALTER TABLE dbo.EquipmentHistory ADD
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
    CONSTRAINT DF_EquipmentHistory_ValidFrom
    DEFAULT SYSUTCDATETIME(),

ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
    CONSTRAINT DF_EquipmentHistory_ValidTo
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),

PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);
GO

ALTER TABLE dbo.EquipmentHistory
SET (SYSTEM_VERSIONING = ON
    (HISTORY_TABLE = dbo.EquipmentHistory_History));
GO

CREATE TABLE dbo.SalaryHistory
(
    SalaryHistoryID INT IDENTITY(1,1) NOT NULL PRIMARY KEY CLUSTERED,
    EmployeeID INT NOT NULL,
    OldSalary DECIMAL(10,2) NULL,
    NewSalary DECIMAL(10,2) NOT NULL,
    EffectiveDate DATE NOT NULL,
    ChangeReason NVARCHAR(300) NULL,

    CONSTRAINT FK_SalaryHistory_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES dbo.Employees(EmployeeID)
);
GO

ALTER TABLE dbo.SalaryHistory ADD
ValidFrom DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN
    CONSTRAINT DF_SalaryHistory_ValidFrom
    DEFAULT SYSUTCDATETIME(),

ValidTo DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN
    CONSTRAINT DF_SalaryHistory_ValidTo
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.9999999'),

PERIOD FOR SYSTEM_TIME (ValidFrom, ValidTo);
GO

ALTER TABLE dbo.SalaryHistory
SET (SYSTEM_VERSIONING = ON
    (HISTORY_TABLE = dbo.SalaryHistory_History));
GO

SELECT *
FROM dbo.PriceHistory
FOR SYSTEM_TIME ALL;

SELECT *
FROM dbo.EmployeeHistory
FOR SYSTEM_TIME ALL;

SELECT *
FROM dbo.PaymentReceipts
FOR SYSTEM_TIME ALL;

SELECT *
FROM dbo.EquipmentHistory
FOR SYSTEM_TIME ALL;

SELECT *
FROM dbo.SalaryHistory
FOR SYSTEM_TIME ALL;