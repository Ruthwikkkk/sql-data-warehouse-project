/*
===============================================================================
Stored Procedure: Bronze Layer Loading (Source -> Bronze)
===============================================================================
Script Overview:
    This stored procedure imports data from external CSV files into the
    'bronze' schema.

    The procedure carries out the following operations:
    - Clears existing records from the bronze tables before importing new data.
    - Executes `BULK INSERT` to transfer data from CSV files into the bronze tables.

Parameters:
    None.
      This procedure does not require any input parameters and does not
      produce any return values.

Execution Example:
    EXEC bronze.load_bronze;

Important:
    The file paths used in the BULK INSERT statements refer to
    'C:\sql\dwh_project\01_datasets\'.

    Update these paths to match the location where your dataset files
    are stored on your computer.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN
DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY 
	SET @batch_start_time = GETDATE();
	PRINT '=============================='
	PRINT 'LOADING BRONZE LAYER'
	PRINT '=============================='

	PRINT '-------------------------------'
	PRINT 'LOADING CRM TABLES'
	PRINT '-------------------------------'

	SET @start_time = GETDATE();
	PRINT 'TRUNCATING TABLE : BRONZE_CRM_CUST INFO'
		TRUNCATE TABLE bronze.crm_cust_info;
	PRINT 'INSERTING DATA INTO:BRONZE_CRM_CUST INFO '
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';

	PRINT 'TRUNCATING TABLE : BRONZE_CRM_PRD_INFO'
		TRUNCATE TABLE bronze.crm_prd_info;
	PRINT 'INSERTING DATA INTO:BRONZE_CRM_PRD_INFO '
	SET @start_time = GETDATE();
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';
	PRINT 'TRUNCATING TABLE : BRONZE_SALES_DETAILS'
		TRUNCATE TABLE bronze.crm_sales_details;
	PRINT 'INSERTING DATA INTO:BRONZE_SALES_DETAILS '
		SET @start_time = GETDATE();
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';
	PRINT '-------------------------------'
	PRINT 'LOADING ERP CUSTOMER TABLES'
	PRINT '-------------------------------'

	PRINT 'TRUNCATING TABLE : bronze.erp_cust_az12'
		TRUNCATE TABLE bronze.erp_cust_az12;
	PRINT 'INSERTING DATA INTO:bronze.erp_cust_az12 '
		SET @start_time = GETDATE();
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';
	PRINT 'TRUNCATING TABLE : bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101;
	PRINT 'INSERTING DATA INTO:bronze.erp_loc_a101 '
		SET @start_time = GETDATE();
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';
			SET @start_time = GETDATE();
	PRINT 'TRUNCATING TABLE : bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
	PRINT 'INSERTING DATA INTO:bronze.erp_loc_a101 '
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\Sai Ruthwik\Desktop\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'LOAD DURATION : '+ CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) +' SECONDS'
		PRINT'----------------';
		SET @batch_end_time = GETDATE();
		PRINT '=========================================='
        PRINT 'Loading Bronze Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '=========================================='
	END TRY 
		BEGIN CATCH
		PRINT'ERROR OCCURD DURING LOADING BRONZE LAYER'
		PRINT'ERROR MESSAGE'+ CAST(ERROR_MESSAGE() AS NVARCHAR);
		PRINT'ERROR MESSAGE' + CAST(ERROR_NUMBER() AS NVARCHAR)
		END CATCH
END 


