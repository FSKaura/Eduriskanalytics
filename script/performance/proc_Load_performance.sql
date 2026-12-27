/* 

Stored procedure: Load performance layer (Academic => Performance)

Purpose:
	This stored procedure performs the (Extract, Transform, Load) ETL process to
	populate the 'performance' schema tables from the academic schema.
	
Action From:
	. truncates performance Table
	.Insert transform and clean data from academic into performance table

parameters:
None.
This stored procedure foes not accept any parameters or return any valus.
Method of execution:
		EXEC academic.load_academic;
*/
CREATE OR ALTER PROCEDURE performance.load_performance AS 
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
			PRINT 'TRUNCATE TABLE performance.academic_results';
			PRINT '=============================';
		TRUNCATE TABLE performance.academic_results
			PRINT '=============================';
			PRINT 'INSERT INTO performance.academic_results';
			PRINT '=========================';

INSERT INTO performance.academic_results(
	result_id,
	student_id,
	course_id,
	academic_session,
	semester,
	credit_Unit,
	ca_score,
	exam_score,
	total_score,
	grade,
	grade_point,
	result_status
)
SELECT 
	result_id,
	student_id,
	course_id,
	academic_session,
	semester,
	credit_Unit,
	CASE 
		WHEN ca_score > 30 THEN 30
		ELSE ca_score
	END ca_score,
	CASE 
		WHEN exam_score > 70 THEN 70
		ELSE exam_score
	END exam_score,
	total_score,
	grade,
	grade_point,
	result_status

FROM (

SELECT 
	TRIM(result_id) AS result_id,
	TRIM(student_id) AS student_id,
	TRIM(course_id) AS course_id,
	TRIM(academic_session) AS academic_session,
	TRIM(semester) AS semester,
	credit_Unit,
	CAST(CAST(ca_score AS Float) AS INT) AS ca_score,
	CAST(CAST(exam_score AS Float) AS INT) AS exam_score,
	CAST(CAST(total_score AS Float) AS INT) AS total_score,
	grade,
	grade_point,
	result_status
FROM academic.academic_results
)t

SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'



		SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.student_risk_assessment';
			PRINT '=============================';
			TRUNCATE TABLE performance.student_risk_assessment
			PRINT '=============================';

INSERT INTO performance.student_risk_assessment(
	risk_id,
	student_id,
	academic_session,
	cgpa,
	average_attendance_percentage,
	failed_courses,
	academic_risk_level,
	recommended_action
)
SELECT 
	TRIM(risk_id) AS risk_id,
	TRIM(student_id) AS student_id,
	TRIM(academic_session) AS academic_session,
	CAST(cgpa AS DECIMAL(5,2)) AS cgpa,
	CAST(average_attendance_percentage AS DECIMAL(5,2)) AS average_attendance_percentage,
	failed_courses,
	TRIM(academic_risk_level) AS academic_risk_level,
	TRIM(recommended_action) AS recommended_action
FROM academic.student_risk_assessment
SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'




SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.study_habits';
			PRINT '=============================';
			TRUNCATE TABLE performance.study_habits
			PRINT '=============================';
INSERT INTO performance.study_habits (
	study_record_id,
	student_id,
	academic_session,
	semester,
	study_hours_per_week,
	library_visits_per_month,
	assignment_completion_percent,
	internet_access,
	academic_support
)


SELECT 
	TRIM(study_record_id) AS study_record_id,
	TRIM(student_id) AS student_id,
	TRIM(academic_session) AS academic_session,
	semester,
	CAST(CAST(TRIM(study_hours_per_week) AS FLOAT) AS INT) AS study_hours_per_week,
	library_visits_per_month,
	assignment_completion_percent,
	internet_access,
	academic_support
FROM academic.study_habits

SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'



SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.attendance';
			PRINT '=============================';
			TRUNCATE TABLE performance.attendance
			PRINT '============================='; 
INSERT INTO performance.attendance (
	attendance_id,
	student_id,
	course_id,
	academic_session,
	semester,
	total_classes,
	classes_attended,
	classes_missed,
	attendance_percentage
)

SELECT
    TRIM(attendance_id)      AS attendance_id,
    TRIM(student_id)         AS student_id,
    TRIM(course_id)          AS course_id,
    TRIM(academic_session)   AS academic_session,
    TRIM(semester)           AS semester,
    total_classes,
    classes_attended,
    classes_missed,
    TRY_CAST(
        REPLACE(REPLACE(REPLACE(REPLACE(attendance_percentage,
            CHAR(13), ''), CHAR(10), ''), '%', ''), ' ', '')
        AS DECIMAL(5,2)) AS attendance_percentage
FROM academic.attendance;
SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'


SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.courses';
			PRINT '=============================';
			TRUNCATE TABLE performance.courses
			PRINT '============================='; 
INSERT INTO performance.courses(
	course_id,
	course_title,
	department_id,
	credit_unit
)

SELECT 
TRIM(course_id) AS course_id,
TRIM(course_title) AS course_title,
TRIM(department_id) AS department_id,
credit_unit
FROM academic.courses
SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'


SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.students';
			PRINT '=============================';
			TRUNCATE TABLE performance.students
			PRINT '============================='; 
INSERT INTO performance.students (
	student_id,
	matriculation_number,
	first_name,
	middle_name,
	last_name,
	gender,
	age,
	state_of_origin,
	faculty_id,
	faculty_name,
	department_id,
	programme,
	admission_year,
	entry_level
)

SELECT 
student_id,
matriculation_number,
TRIM(first_name) AS first_name,
COALESCE( TRIM(middle_name), 'unknown') middle_name,
TRIM(last_name) AS last_name,
CASE	
		WHEN UPPER(TRIM(gender)) = 'F' THEN 'Female'
		ELSE 'Male'
	END gender,
age,
TRIM(state_of_origin) AS state_of_origin,
faculty_id,
TRIM(faculty_name) AS faculty_name,
department_id,
TRIM(programme) AS programme,
admission_year,
entry_level
FROM academic.students
SET @end_time = GETDATE()
PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'



-- After cheching for duplicate, unwanted spaces andf data standardization 
-- we are loading the data to our performance table
SET @start_time = GETDATE()
			PRINT '=========================';
			PRINT 'TRUNCATE TABLE performance.departments';
			PRINT '=============================';
			TRUNCATE TABLE performance.departments
			PRINT '============================='; 
INSERT INTO performance.departments(
	department_id,
	department_name,
	department_code,
	faculty_id,
	faculty_name
)
SELECT 
TRIM(department_id) department_id,
TRIM(department_name) department_name,
UPPER(department_code) department_code,
faculty_id,
TRIM(faculty_name) faculty_name
FROM academic.departments
	SET @end_time = GETDATE()
	PRINT 'Loading Duration: ' + CAST(DATEDIFF(second, @start_time,@end_time) AS NVARCHAR)+ 'seconds'

	SET @batch_end_time = GETDATE();
		PRINT '=============================================';
		PRINT 'Loading performance Layer is Completed';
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
