
Create or Alter Procedure bronze.load_bronze As
Begin
	Declare @start_time DateTime, @end_time DateTime, @start_session DateTime, @end_session DateTime;
	Begin Try
		Print '========================================================';
		Print 'LOADING BRONZE LAYER';
		Print '========================================================';

		Print '--------------------------------------------------------';
		Print 'LOADING CRM TABLES';
		Print '--------------------------------------------------------';

		Print '>> Truncating Table bronze.crm_cust_info';
		Print '>> Inserting Data Into : Table bronze.crm_cust_info';
		--bronze.crm_cust_info
		Set @start_time = GetDate();
		Set @start_session = GetDate();
		Truncate Table bronze.crm_cust_info;

		Bulk Insert bronze.crm_cust_info
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);
		Set @end_time = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @end_time, @start_time) as Nvarchar) + 'seconds';

		Print '>> Truncating Table bronze.crm_prd_info';
		Print '>> Inserting Data Into : Table bronze.crm_prd_info';
		--bronze.crm_prd_info

		Set @start_time = GetDate();

		Truncate Table bronze.crm_prd_info;

		Bulk Insert bronze.crm_prd_info
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);

		Set @end_time = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @end_time, @start_time) as Nvarchar) + 'seconds';

		Print '>> Truncating Table bronze.crm_sales_details';
		Print '>> Inserting Data Into : Table bronze.crm_sales_details';

		--bronze.crm_sales_details
		Set @start_time = GetDate();

		Truncate Table bronze.crm_sales_details;

		Bulk Insert bronze.crm_sales_details
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);

		Set @end_time = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @end_time, @start_time) as Nvarchar) + 'seconds';

		Print '--------------------------------------------------------';
		Print 'LOADING ERP TABLES';
		Print '--------------------------------------------------------';

		Print '>> Truncating Table bronze.erp_cust_az12';
		Print '>> Inserting Data Into : Table bronze.erp_cust_az12';
		--bronze.erp_cust_az12
		
		Set @start_time = GetDate();

		Truncate Table bronze.erp_cust_az12;

		Bulk Insert bronze.erp_cust_az12
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);

		Set @end_time = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @end_time, @start_time) as Nvarchar) + 'seconds';

		Print '>> Truncating Table bronze.erp_loc_a101';
		Print '>> Inserting Data Into : Table bronze.erp_loc_a101';
		--bronze.erp_loc_a101

		Set @start_time = GetDate();

		Truncate Table bronze.erp_loc_a101;

		Bulk Insert bronze.erp_loc_a101
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);

		Set @end_time = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @end_time, @start_time) as Nvarchar) + 'seconds';

		Print '>> Truncating Table bronze.erp_px_cat_g1v2';
		Print '>> Inserting Data Into : Table bronze.erp_px_cat_g1v2';
		--bronze.erp_px_cat_g1v2

		Set @start_time = GetDate();

		Truncate Table bronze.erp_px_cat_g1v2;

		Bulk Insert bronze.erp_px_cat_g1v2
		from 'C:\Users\r.singh.bhadauriya\OneDrive - Accenture\Documents\DWH\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		With (
			FirstRow = 2,
			FieldTerminator = ',',
			Tablock
		);

		Set @end_time = GetDate();
		Set @end_session = GetDate();
		Print ' Time Taken : ' + Cast(DateDiff(second, @start_time, @end_time) as Nvarchar) + 'seconds';
		Print ' Total Time Taken : ' + Cast(DateDiff(second, @start_session, @end_session) as Nvarchar) + 'seconds';

	End Try
	Begin Catch
		Print '===================================================================';
		Print 'Error Loading Bronze Layer';
		Print '===================================================================';
		Print 'Error Message' + Error_message();
		Print 'Error Message' + Cast(Error_number() as Nvarchar);
		Print 'Error Message' + Cast(Error_State() as Nvarchar);
	End Catch
End;