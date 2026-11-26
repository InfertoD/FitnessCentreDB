USE FitnessCentreDB;
GO

DECLARE @EmployeeID INT;
DECLARE @PositionID INT;
DECLARE @ServiceID INT;
DECLARE @PaymentID INT;
DECLARE @SportHallID INT;

SELECT TOP (1) @EmployeeID = EmployeeID
FROM dbo.Employees
ORDER BY EmployeeID;

SELECT TOP (1) @PositionID = PositionID
FROM dbo.Positions
ORDER BY PositionID;

SELECT TOP (1) @ServiceID = ServiceID
FROM dbo.Services
ORDER BY ServiceID;

SELECT TOP (1) @PaymentID = PaymentID
FROM dbo.Payment
ORDER BY PaymentID;

SELECT TOP (1) @SportHallID = SportHallID
FROM dbo.SportHalls
ORDER BY SportHallID;

IF @EmployeeID IS NULL OR @PositionID IS NULL
   OR @ServiceID IS NULL OR @PaymentID IS NULL
   OR @SportHallID IS NULL
BEGIN
    THROW 50001, 'Необхідні записи у вихідних таблицях відсутні.', 1;
END;

DECLARE @PriceIDs TABLE (ID INT);

INSERT INTO dbo.PriceHistory
(ServiceID, MembershipID, OldPrice, NewPrice, ChangeDate, ChangeReason)
OUTPUT INSERTED.PriceHistoryID INTO @PriceIDs

VALUES
(@ServiceID, NULL, 300.00, 350.00, '2026-11-01', N'Планове підвищення вартості послуги');

DECLARE @PriceID INT;

SELECT @PriceID = ID FROM @PriceIDs;


DECLARE @EmployeeHistoryIDs TABLE (ID INT);

INSERT INTO dbo.EmployeeHistory
(EmployeeID, PositionID, HireDate, DismissalDate, DismissalReason)
OUTPUT INSERTED.EmployeeHistoryID
INTO @EmployeeHistoryIDs
VALUES
(@EmployeeID, @PositionID, '2024-03-01', '2026-10-31', N'Звільнення за власним бажанням');

DECLARE @EmployeeHistoryID INT;

SELECT @EmployeeHistoryID = ID
FROM @EmployeeHistoryIDs;

DECLARE @ReceiptIDs TABLE (ID INT);

INSERT INTO dbo.PaymentReceipts
(PaymentID, ReceiptNumber, PaymentDate, Amount, PaymentMethod)
OUTPUT INSERTED.ReceiptID INTO @ReceiptIDs
VALUES
(@PaymentID, N'REC-2026-001', '2026-11-15 12:30:00', 350.00, N'Готівка');

DECLARE @ReceiptID INT;

SELECT @ReceiptID = ID FROM @ReceiptIDs;

DECLARE @EquipmentIDs TABLE (ID INT);

INSERT INTO dbo.EquipmentHistory
(SportHallID, EquipmentName, OperationType, OperationDate, Cost, Description)
OUTPUT INSERTED.EquipmentHistoryID INTO @EquipmentIDs
VALUES
(@SportHallID, N'Бігова доріжка', N'Repair', '2026-11-10', 2500.00, N'Планове технічне обслуговування');

DECLARE @EquipmentID INT;

SELECT @EquipmentID = ID FROM @EquipmentIDs;

DECLARE @SalaryIDs TABLE (ID INT);

INSERT INTO dbo.SalaryHistory
(EmployeeID, OldSalary, NewSalary, EffectiveDate, ChangeReason)
OUTPUT INSERTED.SalaryHistoryID INTO @SalaryIDs
VALUES
(@EmployeeID, 12000.00, 15000.00, '2026-11-01', N'Підвищення заробітної плати');

DECLARE @SalaryID INT;

SELECT @SalaryID = ID FROM @SalaryIDs;


UPDATE dbo.PriceHistory
SET NewPrice = 400.00
WHERE PriceHistoryID = @PriceID;


UPDATE dbo.EmployeeHistory
SET DismissalReason =
    N'Звільнення за власним бажанням працівника'
WHERE EmployeeHistoryID = @EmployeeHistoryID;


UPDATE dbo.PaymentReceipts
SET Amount = 360.00
WHERE ReceiptID = @ReceiptID;


UPDATE dbo.EquipmentHistory
SET Cost = 2700.00
WHERE EquipmentHistoryID = @EquipmentID;


UPDATE dbo.SalaryHistory
SET NewSalary = 17000.00
WHERE SalaryHistoryID = @SalaryID;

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