
/*
===============================================================================
Purpose:
    Create a stored procedure to load raw warehouse data into the Bronze Layer.

    The procedure truncates the existing Bronze table, imports fresh data
    from the source CSV file using BULK INSERT, and calculates the total
    data-loading duration.

    This supports repeatable and automated data loading during development.

===============================================================================
*/

CREATE OR ALTER PROCEDURE load_bronze_layer
AS
BEGIN

    DECLARE @start_time DATETIME2,
            @end_time   DATETIME2;

    -- Capture the start time of the loading process.
    SET @start_time = GETDATE();

    PRINT '>> Truncating Table: 'bronze.warehouse_info';

    TRUNCATE TABLE bronze.warehouse_info;

    PRINT '>> Inserting Data Into: 'bronze.warehouse_info';

    BULK INSERT bronze.warehouse_info
    FROM 'C:\Users\admin\Downloads\archive\FMCG_data.csv'
    WITH
    (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        ROWTERMINATOR = '0x0A',
        TABLOCK
    );

    -- Capture the completion time after data loading.
    SET @end_time = GETDATE();

    PRINT '>> Load Duration: '
        + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
        + ' seconds';

END;
GO

-- Execute the stored procedure to load the Bronze Layer.
EXEC load_bronze_layer;
GO
