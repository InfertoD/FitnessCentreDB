
DECLARE @NewTrainingID INT;
DECLARE @NewRecordID INT;

EXEC dbo.sp_SetTraining
    @TrainingID = @NewTrainingID OUTPUT,
    @RecordTrainingID = @NewRecordID OUTPUT,
    @TrainingDate = '2026-11-25',
    @StartTime = '10:00:00',
    @TrainingDuration = '01:00:00',
    @EmployeeID = 689424,
    @SportHallID = 552718,
    @ClientID = 114883,
    @ServiceID = 316394,
    @MaxMembers = 10,
    @TrainingStatus = N'Active',
    @RecordStatus = N'Confirmed';

SELECT
    @NewTrainingID AS [New Training ID],
    @NewRecordID AS [New Record ID];
