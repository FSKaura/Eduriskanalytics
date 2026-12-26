/* On this script we are bulk inserting into our table from the dat sourse:
Purpose:
	The script pull out data in bulk from the data sourse to the newly create tables for analysis
	It truncate by dropping everything and bulk insert
	We also provide details that describe the loading duration time for each tables
	also full load duration for the entire tables
	We are also controlling the errors by defining try  and catch method
	We create or alter procedure and put the tables in it.

Method of execution:
		EXEC academic.load_academic;

*/


CREATE OR ALTER PROCEDURE academic.load_academic AS 
 BEGIN
	 BEGIN TRY
		 DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
			
		SET @batch_start_time = GETDATE()
		PRINT '====================================================';
		PRINT 'Loading Academic Layer'
		PRINT '====================================================';

		PRINT '---------------------------------------------------';
		PRINT 'Loading Department Tables';
		PRINT '---------------------------------------------------';

			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.departments';
			PRINT '=============================';
			TRUNCATE TABLE academic.departments 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.departments';
			PRINT '=========================';
			BULK INSERT academic.departments 
			FROM 'C:\Users\f\Desktop\student_data_practice1\Departments.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)
			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'
			
			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.students';
			PRINT '=============================';
			TRUNCATE TABLE academic.students 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.students';
			PRINT '=========================';
			BULK INSERT academic.students 
			FROM 'C:\Users\f\Desktop\student_data_practice1\students.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)
			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'


			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.courses';
			PRINT '=============================';
			TRUNCATE TABLE academic.courses 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.courses';
			PRINT '=========================';
			BULK INSERT academic.courses 
			FROM 'C:\Users\f\Desktop\student_data_practice1\courses.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)
			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'

			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.academic_results';
			PRINT '=============================';
			TRUNCATE TABLE academic.academic_results 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.academic_results';
			PRINT '=========================';
			BULK INSERT academic.academic_results 
			FROM 'C:\Users\f\Desktop\student_data_practice1\Academic_Results.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)
			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'

			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.attendance';
			PRINT '=============================';
			TRUNCATE TABLE academic.attendance 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.attendance';
			PRINT '=========================';
			BULK INSERT academic.attendance 
			FROM 'C:\Users\f\Desktop\student_data_practice1\attendance.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)
			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'

			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.study_habits';
			PRINT '=============================';
			TRUNCATE TABLE academic.study_habits 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.study_habits';
			PRINT '=========================';
			BULK INSERT academic.study_habits 
			FROM 'C:\Users\f\Desktop\student_data_practice1\study_habits.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)


			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'
		

			SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE academic.student_risk_assessment';
			PRINT '=============================';
			TRUNCATE TABLE academic.student_risk_assessment 
			PRINT '=============================';
			PRINT 'BULK INSERTING: academic.student_risk_assessment';
			PRINT '=========================';
			BULK INSERT academic.student_risk_assessment 
			FROM 'C:\Users\f\Desktop\student_data_practice1\student_risk_assessment.csv'
			WITH (
				FIRSTROW	= 2,
				FIELDTERMINATOR		= ',',
				ROWTERMINATOR = '0x0a',
				TABLOCK
			)


			SET @end_time = GETDATE()
			PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'
		
		
		SET @batch_end_time = GETDATE();
		PRINT '=============================================';
		PRINT 'Loading Academic Layer is Complete';
		PRINT '	- Total load Duration:'  +CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
		PRINT '=============================================';
	
		
		END TRY
		BEGIN CATCH
			PRINT '=========================';
			PRINT 'CONTROLLING ERROR MESSAGE';
			PRINT 'ERROR MESSEGE: ' + ERROR_MESSAGE()
			PRINT 'ERROR MESSEGE: ' + CAST(ERROR_NUMBER() AS NVARCHAR)
			PRINT 'ERROR MESSEGE: ' + CAST(ERROR_STATE() AS NVARCHAR)
			PRINT '=========================';
		END CATCH
END

