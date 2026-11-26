USE FitnessCentreDB;
GO

SELECT
    c.ClientID AS [Client ID],
    c.FirstName + N' ' + c.LastName AS [Client],
    t.TrainingID AS [Training ID],
    e.FirstName + N' ' + e.LastName AS [Trainer],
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
WHERE p.PositionID IN (289424, 252718);


SELECT
    p.PaymentID AS [Payment ID],
    c.FirstName + N' ' + c.LastName AS [Client],
    m.MembershipID AS [Membership Id],
    m.MembershipName AS [Membership Name],
    p.PaymentSum AS [Total Price]
FROM Payment AS p
INNER JOIN Clients AS c
    ON p.ClientID = c.ClientID
INNER JOIN Memberships AS m
    ON p.MembershipID = m.MembershipID;


SELECT
    e.EmployeeID AS [Employee ID],
    e.FirstName + N' ' + e.LastName AS [Employee],
    p.PositionID AS [Position ID],
    p.PositionName AS [Position Name]
FROM Employees AS e
INNER JOIN Positions AS p
    ON e.PositionID = p.PositionID;


    
SELECT
    c.ClientID AS [Client ID],
    c.FirstName + N' ' + c.LastName AS [Client],
    s.ServiceID AS [Service ID],
    s.ServiceName AS [Service Name]
FROM Clients AS c
INNER JOIN GettingServices AS gs
    ON c.ClientID = gs.ClientID
INNER JOIN Services AS s
    ON gs.ServiceID = s.ServiceID;


SELECT
    t.TrainingID AS [Training ID],
    c.FirstName + N' ' + c.LastName AS [Client],
    rt.RecordTrainingID AS [Record ID]
FROM Trainings AS t
INNER JOIN RecordTrainings AS rt
    ON t.TrainingID = rt.TrainingID
INNER JOIN Clients AS c
    ON rt.ClientID = c.ClientID;


SELECT
    t.TrainingID AS [Training ID],
    s.ServiceName AS [Session Name],
    e.FirstName + N' ' + e.LastName AS [Trainer],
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
WHERE e.PositionID IN (289424, 252718);


DECLARE @SearchDate DATE = '2026-10-15';
DECLARE @WorkStart TIME(0) = '08:00:00';
DECLARE @WorkEnd TIME(0) = '20:00:00';
DECLARE @SlotDuration INT = 60;


;WITH TimeSlots AS
(
    SELECT @WorkStart AS SlotStart

    UNION ALL

    SELECT CAST(
        DATEADD(MINUTE, @SlotDuration, SlotStart)
        AS TIME(0)
    )
    FROM TimeSlots
    WHERE DATEADD(MINUTE, @SlotDuration, SlotStart) < @WorkEnd
)
SELECT
    @SearchDate AS [Date],
    CONCAT(e.FirstName, ' ', e.LastName) AS [Trainer],
    ts.SlotStart AS [Free time to get record]
FROM TimeSlots AS ts
CROSS JOIN Employees AS e
INNER JOIN Positions AS p
    ON e.PositionID = p.PositionID
WHERE p.PositionID IN (289424, 252718)
  AND DATEADD(MINUTE, @SlotDuration, ts.SlotStart) <= @WorkEnd
  AND NOT EXISTS
  (
      SELECT 1
      FROM Trainings AS t
      WHERE t.TrainingDate = @SearchDate
        AND t.EmployeeID = e.EmployeeID
        AND ts.SlotStart <
    CAST(
        DATEADD(
            SECOND,
            DATEDIFF(
                SECOND,
                CAST('00:00:00' AS TIME),
                t.TrainingDuration
            ),
            CAST(t.StartTime AS DATETIME)
        ) AS TIME(0)
    )
AND DATEADD(
        MINUTE,
        @SlotDuration,
        CAST(ts.SlotStart AS DATETIME)
    ) > CAST(t.StartTime AS DATETIME)
  )
ORDER BY
    e.LastName,
    e.FirstName,
    ts.SlotStart
OPTION (MAXRECURSION 1000);


SELECT 
    t.TrainingDate AS [Date],
    CONCAT(e.FirstName, ' ', e.LastName) AS [Trainer],
    t.StartTime AS [Training start],
    t.TrainingDuration AS [Training duration],
    rt.ServiceID AS [Recorded training]

FROM RecordTrainings AS rt
INNER JOIN Trainings AS t
    ON t.TrainingID = rt.TrainingID
INNER JOIN Employees AS e
    ON t.EmployeeID = e.EmployeeID
INNER JOIN Positions AS p
    ON e.PositionID = p.PositionID
WHERE p.PositionID IN (289424, 252718)
ORDER BY
    e.LastName,
    e.FirstName,
    t.StartTime;
