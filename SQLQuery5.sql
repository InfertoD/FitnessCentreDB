
USE FitnessCentreDB;
GO

-- 1. Видаляємо всі зовнішні ключі
DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql +=
    N'ALTER TABLE '
    + QUOTENAME(OBJECT_SCHEMA_NAME(parent_object_id))
    + N'.' + QUOTENAME(OBJECT_NAME(parent_object_id))
    + N' DROP CONSTRAINT ' + QUOTENAME(name) + N';'
    + CHAR(10)
FROM sys.foreign_keys;

EXEC sp_executesql @sql;
GO

-- 2. Видаляємо всі таблиці
DECLARE @sql2 NVARCHAR(MAX) = N'';

SELECT @sql2 +=
    N'DROP TABLE '
    + QUOTENAME(SCHEMA_NAME(schema_id))
    + N'.' + QUOTENAME(name) + N';'
    + CHAR(10)
FROM sys.tables;

EXEC sp_executesql @sql2;
GO

