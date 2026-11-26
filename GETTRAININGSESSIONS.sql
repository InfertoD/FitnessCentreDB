USE FitnessCentreDB;
GO

CREATE OR ALTER PROCEDURE dbo.sp_GetTrainingSessions
    @TrainingID INT = NULL,
    @ServiceName NVARCHAR(100) = NULL,
    @TrainerName NVARCHAR(100) = NULL,
    @PositionID INT = NULL,
    @PageSize INT = 20,
    @PageNumber INT = 1,
    @SortColumn VARCHAR(50) = 'TrainingID',
    @SortDirection BIT = 0
AS
BEGIN
    IF @PageSize <= 0 OR @PageNumber <= 0
    BEGIN
        PRINT 'Incorrect PageSize or PageNumber';
        RETURN;
    END;

    IF @SortColumn NOT IN
    ('TrainingID', 'SessionName', 'Trainer',
     'TrainerPosition', 'SportHallName')
    BEGIN
        PRINT 'Incorrect SortColumn';
        RETURN;
    END;

    IF @PositionID IS NOT NULL
       AND @PositionID NOT IN (289424, 252718)
    BEGIN
        PRINT 'Incorrect PositionID';
        RETURN;
    END;

    SELECT
        t.TrainingID AS [Training ID],
        s.ServiceName AS [Session Name],
        CONCAT(e.FirstName, N' ', e.LastName) AS [Trainer],
        p.PositionName AS [Trainer Position],
        sh.SportHallName AS [Sport Hall Name]
    FROM Trainings AS t
    INNER JOIN RecordTrainings AS rt
        ON t.TrainingID = rt.TrainingID
    INNER JOIN Services AS s
        ON rt.ServiceID = s.ServiceID
    INNER JOIN Employees AS e
        ON t.EmployeeID = e.EmployeeID
    INNER JOIN Positions AS p
        ON e.PositionID = p.PositionID
    INNER JOIN SportHalls AS sh
        ON t.SportHallID = sh.SportHallID
    WHERE e.PositionID IN (289424, 252718)
      AND (t.TrainingID = @TrainingID OR @TrainingID IS NULL)
      AND (p.PositionID = @PositionID OR @PositionID IS NULL)
      AND (s.ServiceName LIKE N'%' + @ServiceName + N'%'
           OR @ServiceName IS NULL)
      AND (
          e.FirstName LIKE N'%' + @TrainerName + N'%'
          OR e.LastName LIKE N'%' + @TrainerName + N'%'
          OR @TrainerName IS NULL
      )
    ORDER BY
    CASE WHEN @SortDirection = 0 AND @SortColumn = 'TrainingID'
        THEN t.TrainingID END ASC,
    CASE WHEN @SortDirection = 0 THEN
        CASE @SortColumn
            WHEN 'SessionName' THEN s.ServiceName
            WHEN 'Trainer' THEN e.LastName
            WHEN 'TrainerPosition' THEN p.PositionName
            WHEN 'SportHallName' THEN sh.SportHallName
        END
    END ASC,

    CASE WHEN @SortDirection = 1 AND @SortColumn = 'TrainingID'
        THEN t.TrainingID END DESC,
    CASE WHEN @SortDirection = 1 THEN
        CASE @SortColumn
            WHEN 'SessionName' THEN s.ServiceName
            WHEN 'Trainer' THEN e.LastName
            WHEN 'TrainerPosition' THEN p.PositionName
            WHEN 'SportHallName' THEN sh.SportHallName
        END
    END DESC

    OFFSET (@PageNumber - 1) * @PageSize ROWS
    FETCH NEXT @PageSize ROWS ONLY;
END;
GO


EXEC dbo.sp_GetTrainingSessions;

EXEC dbo.sp_GetTrainingSessions
       @TrainingID = 831469;

EXEC dbo.sp_GetTrainingSessions 
       @ServiceName = N'Personal Training';

EXEC dbo.sp_GetTrainingSessions 
       @TrainerName = N'Anastasia';

EXEC dbo.sp_GetTrainingSessions 
       @PositionID = 289424;

EXEC dbo.sp_GetTrainingSessions
    @SortColumn = 'SportHallName',
    @SortDirection = 1;

EXEC dbo.sp_GetTrainingSessions
    @PageSize = 5,
    @PageNumber = 2;
