--execute code from bronze layer--
exec bronze.load_bronze
--=======================================================
create or alter procedure bronze.load_bronze as 
begin
    declare @start_time datetime, @end_time datetime, @batch_start_time datetime, @batch_end_time datetime;
    begin try
        set @batch_start_time = getdate()
        print '====================================================';
        print 'loading bronze layer';
        print '====================================================';

        print '====================================================';
        print 'loading crm table';
        print '====================================================';

        set @start_time = GETDATE()
        print'>> truncating TABLE: bronze.crm_cust_info'
        truncate table bronze.crm_cust_info;
        print'>> inserting bronze.crm_cust_info'
        bulk insert bronze.crm_cust_info 
        from 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        with (
	        firstrow = 2,
	        fieldterminator = ',',
	        tablock
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'



        set @start_time = GETDATE()
        print'>> truncating TABLE bronze.crm_prd_info'
        TRUNCATE TABLE bronze.crm_prd_info;
        print'>> inserting bronze.crm_prd_info'
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'


        set @start_time = GETDATE()
        print'>> truncating TABLE bronze.crm_sales_details'
        TRUNCATE TABLE bronze.crm_sales_details;
        print'>> inserting bronze.crm_sales_details'
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'


        set @start_time = GETDATE()
        print'>> truncating TABLE bronze.erp_loc_a101'
        TRUNCATE TABLE bronze.erp_loc_a101;
        print'>> inserting bronze.erp_loc_a101'
        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'


        set @start_time = GETDATE()
        print'>> truncating TABLE bronze.erp_cust_az12'
        TRUNCATE TABLE bronze.erp_cust_az12;
        print'>> inserting bronze.erp_cust_az12'
        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'

        set @start_time = GETDATE()
        print'>> truncating TABLE bronze.erp_px_cat_g1v2'
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        print'>> inserting bronze.erp_px_cat_g1v2'
        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\HP\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        set @end_time = GETDATE()
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        print '>>--------------------------------------------------------'

        set @batch_end_time = getdate()
        print '==========================================='
        print 'loading bronze layer is completed'
        print 'total load duration:' + cast(datediff(second, @batch_start_time, @batch_end_time) as nvarchar) + 'seconds';
        print '==========================================='
    end try
    begin catch
        PRINT '=========================================='
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '=========================================='
    end catch
end
