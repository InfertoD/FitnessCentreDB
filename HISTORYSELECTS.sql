USE FitnessCentreDB;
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

GO
