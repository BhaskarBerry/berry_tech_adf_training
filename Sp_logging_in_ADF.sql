
CREATE OR ALTER PROCEDURE dbo.EmailNotification
(
    @status       VARCHAR(20),
    @ADFName      VARCHAR(100),
    @pipelineName VARCHAR(150),
    @triggerName  VARCHAR(150),
    @errorMessage VARCHAR(MAX) = NULL,
    @to      VARCHAR(255) = 'bhaskarreddy90@outlook.com'
)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @subject VARCHAR(300);
    DECLARE @body    VARCHAR(MAX);

    -- Pipeline Started
    IF LOWER(@status) = 'start'
    BEGIN
        SET @subject = 'ADF Pipeline Started - ' + @pipelineName;

        SET @body =
            'Hello Team,' + CHAR(13) + CHAR(10) +
            'The Azure Data Factory pipeline execution has started.' +
            CHAR(13) + CHAR(10) +
            'ADF Name: ' + @ADFName +
            CHAR(13) + CHAR(10) +
            'Pipeline Name: ' + @pipelineName +
            CHAR(13) + CHAR(10) +
            'Trigger Name: ' + @triggerName +
            CHAR(13) + CHAR(10) +
            'Status: STARTED';
    END

    -- Pipeline Success
    ELSE IF LOWER(@status) = 'success'
    BEGIN
        SET @subject = 'ADF Pipeline Succeeded - ' + @pipelineName;

        SET @body =
            'Hello Team,' + CHAR(13) + CHAR(10) +
            'The Azure Data Factory pipeline executed successfully.' +
            CHAR(13) + CHAR(10) +
            'ADF Name: ' + @ADFName +
            CHAR(13) + CHAR(10) +
            'Pipeline Name: ' + @pipelineName +
            CHAR(13) + CHAR(10) +
            'Trigger Name: ' + @triggerName +
            CHAR(13) + CHAR(10) +
            'Status: SUCCESS' +
            CHAR(13) + CHAR(10) +
            'No errors reported.';
    END

    -- Pipeline Failed
    ELSE IF LOWER(@status) = 'failed'
    BEGIN
        SET @subject = 'ALERT: ADF Pipeline Failed - ' + @pipelineName;

        SET @body =
            'Hello Team,' + CHAR(13) + CHAR(10) +
            'The Azure Data Factory pipeline execution has failed.' +
            CHAR(13) + CHAR(10) +
            'ADF Name: ' + @ADFName +
            CHAR(13) + CHAR(10) +
            'Pipeline Name: ' + @pipelineName +
            CHAR(13) + CHAR(10) +
            'Trigger Name: ' + @triggerName +
            CHAR(13) + CHAR(10) +
            'Status: FAILED' +
            CHAR(13) + CHAR(10) +
            'Error Message: ' +
            COALESCE(@errorMessage, 'No error details available.');
    END

    ELSE
    BEGIN
        THROW 50001,
        'Invalid pipeline status. Use Start, Success, or Failed.', 1;
    END;

    -- Return email details
    SELECT
        @to AS [to],
        @subject AS subject,
        @body AS body;

END;
GO
------------
EXEC dbo.EmailNotification
    @status = 'Failed',
    @ADFName = 'Dev ADF',
    @pipelineName = 'PL_Load_Orders',
    @triggerName = 'Daily_Trigger',
    @errorMessage = 'Source SQL connection failed.';


EXEC dbo.EmailNotification
    @status = 'Success',
    @ADFName = 'Dev ADF',
    @pipelineName = 'PL_Load_Orders',
    @triggerName = 'Daily_Trigger',
    @errorMessage = NULL;

EXEC dbo.EmailNotification
    @status = 'Failed',
    @ADFName = 'Dev ADF',
    @pipelineName = 'PL_Load_Orders',
    @triggerName = 'Daily_Trigger',
    @errorMessage = 'Source SQL connection failed.';