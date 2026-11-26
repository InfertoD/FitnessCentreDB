USE FitnessCentreDB;
GO

CREATE OR ALTER PROCEDURE dbo.sp_GetClientTrainings
    @PositionID INT = NULL,
    @ClientID INT = NULL,
    @TrainerName NVARCHAR(100) = NULL,
    @PageSize INT = 20,
    @PageNumber INT = 1,
    @SortColumn VARCHAR(50) = 'ClientID',
    @SortDirection VARCHAR(4) = 'ASC'
AS
BEGIN
    SET NOCOUNT ON;

    -- Перевірка параметрів пагінації
    IF @PageSize <= 0 OR @PageNumber <= 0
    BEGIN
        PRINT 'PageSize and PageNumber must be greater than 0';
        RETURN;
    END;

    -- Перевірка напрямку сортування
    IF UPPER(@SortDirection) NOT IN ('ASC', 'DESC')
    BEGIN
        PRINT 'Incorrect SortDirection';
        RETURN;
    END;

    -- Перевірка стовпця сортування
    IF @SortColumn NOT IN
    ('ClientID', 'Client', 'TrainingID', 'Trainer', 'Position', 'SportHallID', 'SportHall')
    BEGIN
        PRINT 'Incorrect SortColumn';
        RETURN;
    END;

    -- Перевірка клієнта
    IF @ClientID IS NOT NULL
       AND NOT EXISTS (
           SELECT 1 FROM Clients
           WHERE ClientID = @ClientID
       )
    BEGIN
        PRINT 'Incorrect ClientID';
        RETURN;
    END;

    -- Перевірка посади
    IF @PositionID IS NOT NULL
       AND NOT EXISTS (
           SELECT 1 FROM Positions
           WHERE PositionID = @PositionID
       )
    BEGIN
        PRINT 'Incorrect PositionID';
        RETURN;
    END;

    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL = N'
    SELECT
        c.ClientID AS [Client ID],
        CONCAT(c.FirstName, N'' '', c.LastName) AS [Client],
        t.TrainingID AS [Training ID],
        CONCAT(e.FirstName, N'' '', e.LastName) AS [Trainer],
        p.PositionName AS [Position],
        sh.SportHallID AS [Sport Hall ID],
        sh.SportHallName AS [Sport Hall]

    FROM Clients AS c
    INNER JOIN RecordTrainings AS rt
        ON c.ClientID = rt.ClientID
    INNER JOIN Trainings AS t
        ON rt.TrainingID = t.TrainingID
    INNER JOIN Employees AS e
        ON t.EmployeeID = e.EmployeeID
    INNER JOIN SportHalls AS sh
        ON t.SportHallID = sh.SportHallID
    INNER JOIN Positions AS p
        ON e.PositionID = p.PositionID

    WHERE p.PositionID IN (289424, 252718)
  AND (@PositionID IS NULL OR p.PositionID = @PositionID)
  AND (@ClientID IS NULL OR c.ClientID = @ClientID)
  AND (
      @TrainerName IS NULL
      OR e.FirstName LIKE N''%'' + @TrainerName + N''%''
      OR e.LastName LIKE N''%'' + @TrainerName + N''%''
  )

    ORDER BY ' +
    CASE @SortColumn
        WHEN 'ClientID' THEN 'c.ClientID'
        WHEN 'Client' THEN 'c.FirstName'
        WHEN 'TrainingID' THEN 't.TrainingID'
        WHEN 'Trainer' THEN 'e.FirstName'
        WHEN 'Position' THEN 'p.PositionName'
        WHEN 'SportHallID' THEN 'sh.SportHallID'
        WHEN 'SportHall' THEN 'sh.SportHallName'
    END
    + ' ' + UPPER(@SortDirection) + N'

    OFFSET (@PageNumber - 1) * @PageSize ROWS
    FETCH NEXT @PageSize ROWS ONLY;';

    EXEC sp_executesql
        @SQL,
        N'@PositionID INT,
          @ClientID INT,
          @TrainerName NVARCHAR(100),
          @PageSize INT,
          @PageNumber INT',
        @PositionID,
        @ClientID,
        @TrainerName,
        @PageSize,
        @PageNumber;
END;
GO
