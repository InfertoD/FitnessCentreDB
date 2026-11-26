USE FitnessCentreDB;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SetClient
    @ClientID INT = NULL OUTPUT,
    @LastName NVARCHAR(100) = NULL,
    @FirstName NVARCHAR(100) = NULL,
    @MiddleName NVARCHAR(100) = NULL,
    @Birthday DATE = NULL,
    @Sex NVARCHAR(10) = NULL,
    @PhoneNumber NVARCHAR(13) = NULL,
    @Email NVARCHAR(100) = NULL,
    @RegisterDate DATE = NULL,
    @ClientStatus NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @Birthday > CAST(GETDATE() AS DATE)
            THROW 50001, N'Date of birth cannot be in the future.', 1;

        BEGIN TRANSACTION;

        IF @ClientID IS NULL
        BEGIN
            IF @FirstName IS NULL OR @LastName IS NULL
                THROW 50002, N'First name and last name are required.', 1;

            SELECT @ClientID = ISNULL(MAX(ClientID), 0) + 1
            FROM dbo.Clients WITH (UPDLOCK, HOLDLOCK);

            INSERT INTO dbo.Clients
            (
                ClientID, LastName, FirstName, MiddleName,
                Birthday, Sex, PhoneNumber, Email,
                RegisterDate, ClientStatus
            )
            VALUES
            (
                @ClientID, @LastName, @FirstName, @MiddleName,
                @Birthday, @Sex, @PhoneNumber, @Email,
                ISNULL(@RegisterDate, CAST(GETDATE() AS DATE)),
                ISNULL(@ClientStatus, N'Active')
            );
        END
        ELSE
        BEGIN
            IF NOT EXISTS (
                SELECT 1
                FROM dbo.Clients
                WHERE ClientID = @ClientID
            )
                THROW 50003, N'Client not found.', 1;

            UPDATE dbo.Clients
            SET
                LastName = ISNULL(@LastName, LastName),
                FirstName = ISNULL(@FirstName, FirstName),
                MiddleName = ISNULL(@MiddleName, MiddleName),
                Birthday = ISNULL(@Birthday, Birthday),
                Sex = ISNULL(@Sex, Sex),
                PhoneNumber = ISNULL(@PhoneNumber, PhoneNumber),
                Email = ISNULL(@Email, Email),
                RegisterDate = ISNULL(@RegisterDate, RegisterDate),
                ClientStatus = ISNULL(@ClientStatus, ClientStatus)
            WHERE ClientID = @ClientID;
        END

        COMMIT TRANSACTION;

        SELECT *
        FROM dbo.Clients
        WHERE ClientID = @ClientID;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SetTraining
    @TrainingID INT = NULL OUTPUT,
    @TrainingDate DATE = NULL,
    @StartTime TIME(0) = NULL,
    @TrainingDuration TIME(0) = NULL,
    @EmployeeID INT = NULL,
    @SportHallID INT = NULL,
    @MaxMembers TINYINT = NULL,
    @TrainingStatus NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @TrainingDuration IS NOT NULL
           AND @TrainingDuration <= '00:00:00'
            THROW 50004, N'Training duration must be greater than zero.', 1;

        IF @MaxMembers = 0
            THROW 50005, N'Maximum number of members must be greater than zero.', 1;

        BEGIN TRANSACTION;

        IF @TrainingID IS NULL
        BEGIN
            IF @TrainingDate IS NULL OR @StartTime IS NULL
               OR @TrainingDuration IS NULL OR @EmployeeID IS NULL
               OR @SportHallID IS NULL OR @MaxMembers IS NULL
               OR @TrainingStatus IS NULL
                THROW 50006, N'All required parameters must be provided.', 1;

            IF NOT EXISTS (
                SELECT 1 FROM dbo.Employees
                WHERE EmployeeID = @EmployeeID
            )
                THROW 50007, N'Employee not found.', 1;

            IF NOT EXISTS (
                SELECT 1 FROM dbo.SportHalls
                WHERE SportHallID = @SportHallID
            )
                THROW 50008, N'Sport hall not found.', 1;

            SELECT @TrainingID = ISNULL(MAX(TrainingID), 0) + 1
            FROM dbo.Trainings WITH (UPDLOCK, HOLDLOCK);

            INSERT INTO dbo.Trainings
            (
                TrainingID, TrainingDate, StartTime,
                TrainingDuration, EmployeeID, SportHallID,
                MaxMembers, TrainingStatus
            )
            VALUES
            (
                @TrainingID, @TrainingDate, @StartTime,
                @TrainingDuration, @EmployeeID, @SportHallID,
                @MaxMembers, @TrainingStatus
            );
        END
        ELSE
        BEGIN
            IF NOT EXISTS (
                SELECT 1 FROM dbo.Trainings
                WHERE TrainingID = @TrainingID
            )
                THROW 50009, N'Training not found.', 1;

            IF @EmployeeID IS NOT NULL AND NOT EXISTS (
                SELECT 1 FROM dbo.Employees
                WHERE EmployeeID = @EmployeeID
            )
                THROW 50010, N'Employee not found.', 1;

            IF @SportHallID IS NOT NULL AND NOT EXISTS (
                SELECT 1 FROM dbo.SportHalls
                WHERE SportHallID = @SportHallID
            )
                THROW 50011, N'Sport hall not found.', 1;

            IF @MaxMembers IS NOT NULL
               AND @MaxMembers < (
                   SELECT COUNT(*)
                   FROM dbo.RecordTrainings
                   WHERE TrainingID = @TrainingID
               )
                THROW 50012, N'New capacity is lower than the number of registered clients.', 1;

            UPDATE dbo.Trainings
            SET
                TrainingDate = ISNULL(@TrainingDate, TrainingDate),
                StartTime = ISNULL(@StartTime, StartTime),
                TrainingDuration = ISNULL(@TrainingDuration, TrainingDuration),
                EmployeeID = ISNULL(@EmployeeID, EmployeeID),
                SportHallID = ISNULL(@SportHallID, SportHallID),
                MaxMembers = ISNULL(@MaxMembers, MaxMembers),
                TrainingStatus = ISNULL(@TrainingStatus, TrainingStatus)
            WHERE TrainingID = @TrainingID;
        END

        COMMIT TRANSACTION;

        SELECT *
        FROM dbo.Trainings
        WHERE TrainingID = @TrainingID;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO

CREATE OR ALTER PROCEDURE dbo.sp_SetRecordTraining
    @RecordTrainingID INT = NULL OUTPUT,
    @ClientID INT = NULL,
    @TrainingID INT = NULL,
    @ServiceID INT = NULL,
    @RecordStatus NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @MaxMembers INT;
    DECLARE @CurrentTrainingID INT;
    DECLARE @MembersCount INT;

    BEGIN TRY
        IF @ClientID IS NULL OR @TrainingID IS NULL
           OR @ServiceID IS NULL
            THROW 50013, N'Client, training and service IDs are required.', 1;

        BEGIN TRANSACTION;

        IF NOT EXISTS (
            SELECT 1 FROM dbo.Clients
            WHERE ClientID = @ClientID
        )
            THROW 50014, N'Client not found.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM dbo.Services
            WHERE ServiceID = @ServiceID
        )
            THROW 50015, N'Service not found.', 1;

        SELECT @MaxMembers = MaxMembers
        FROM dbo.Trainings WITH (UPDLOCK, HOLDLOCK)
        WHERE TrainingID = @TrainingID;

        IF @MaxMembers IS NULL
            THROW 50016, N'Training not found.', 1;

        IF @RecordTrainingID IS NOT NULL
        BEGIN
            SELECT @CurrentTrainingID = TrainingID
            FROM dbo.RecordTrainings
            WHERE RecordTrainingID = @RecordTrainingID;

            IF @CurrentTrainingID IS NULL
                THROW 50017, N'Training record not found.', 1;
        END

        IF EXISTS (
            SELECT 1
            FROM dbo.RecordTrainings
            WHERE ClientID = @ClientID
              AND TrainingID = @TrainingID
              AND RecordTrainingID <> ISNULL(@RecordTrainingID, -1)
        )
            THROW 50018, N'Client is already registered for this training.', 1;

        IF @RecordTrainingID IS NULL
           OR @CurrentTrainingID <> @TrainingID
        BEGIN
            SELECT @MembersCount = COUNT(*)
            FROM dbo.RecordTrainings
            WHERE TrainingID = @TrainingID;

            IF @MembersCount >= @MaxMembers
                THROW 50019, N'No available places for this training.', 1;
        END

        IF @RecordTrainingID IS NULL
        BEGIN
            IF @RecordStatus IS NULL
                THROW 50020, N'Record status is required.', 1;

            SELECT @RecordTrainingID =
                ISNULL(MAX(RecordTrainingID), 0) + 1
            FROM dbo.RecordTrainings WITH (UPDLOCK, HOLDLOCK);

            INSERT INTO dbo.RecordTrainings
            (
                RecordTrainingID, ClientID,
                TrainingID, ServiceID, RecordStatus
            )
            VALUES
            (
                @RecordTrainingID, @ClientID,
                @TrainingID, @ServiceID, @RecordStatus
            );
        END
        ELSE
        BEGIN
            UPDATE dbo.RecordTrainings
            SET
                ClientID = @ClientID,
                TrainingID = @TrainingID,
                ServiceID = @ServiceID,
                RecordStatus = ISNULL(@RecordStatus, RecordStatus)
            WHERE RecordTrainingID = @RecordTrainingID;
        END

        COMMIT TRANSACTION;

        SELECT
            rt.RecordTrainingID AS [Record ID],
            c.FirstName + N' ' + c.LastName AS [Client Name],
            t.TrainingDate AS [Training Date],
            t.StartTime AS [Start Time],
            s.ServiceName AS [Service Name],
            rt.RecordStatus AS [Record Status]
        FROM dbo.RecordTrainings AS rt
        INNER JOIN dbo.Clients AS c
            ON rt.ClientID = c.ClientID
        INNER JOIN dbo.Trainings AS t
            ON rt.TrainingID = t.TrainingID
        INNER JOIN dbo.Services AS s
            ON rt.ServiceID = s.ServiceID
        WHERE rt.RecordTrainingID = @RecordTrainingID;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO

