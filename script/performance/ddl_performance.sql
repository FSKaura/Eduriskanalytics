/* 
	This script creste performance Table
Purpose:
this script create tables in the performance schema
	this is defined with some techniques which if execute it drop the existing table and recreate
	from afresh.
	the script is pre_define of the DDL structure of Academic table
*/
--We are creating Table with the name academic.department
IF OBJECT_ID('performance.departments', 'U') IS NOT NULL
DROP TABLE performance.departments;		-- If table name exists drop it
CREATE TABLE performance.departments(
	department_id		VARCHAR (50) NOT NULL,
	department_name		VARCHAR(50),
	department_code		VARCHAR(50),
	faculty_id			VARCHAR(50),
	faculty_name		VARCHAR(200),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
);


--We are creating Table with the name academic.students
IF OBJECT_ID('performance.students', 'U') IS NOT NULL
DROP TABLE performance.students;		-- If table name exists drop it
CREATE TABLE performance.students(
	student_id				VARCHAR (50) NOT NULL,
	matriculation_number	VARCHAR (50),
	first_name				VARCHAR (50),
	middle_name				VARCHAR (50),
	last_name				VARCHAR (50),
	gender					VARCHAR (50),
	age						VARCHAR (50),
	state_of_origin			VARCHAR (50),
	faculty_id 				VARCHAR (50),
	faculty_name			VARCHAR (200),
	department_id			VARCHAR (50),
	programme				VARCHAR (50),
	admission_year			VARCHAR (50),
	entry_level				VARCHAR (50),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)


--We are creating Table with the name academic.courses
IF OBJECT_ID('performance.courses', 'U') IS NOT NULL
DROP TABLE performance.courses;		-- If table name exists drop it
CREATE TABLE performance.courses (
	course_id		VARCHAR (50) NOT NULL,
	course_title	VARCHAR (200),
	department_id	VARCHAR (50) NOT NULL,
	credit_unit		INT,
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)


--We are creating Table with the name academic_Results
IF OBJECT_ID('performance.academic_results', 'U') IS NOT NULL
DROP TABLE performance.academic_Results;		-- If table name exists drop it
CREATE TABLE performance.academic_Results(
	result_id			VARCHAR (50) NOT NULL,
	student_id			VARCHAR (50) NOT NULL,
	course_id			VARCHAR (50) NOT NULL,
	academic_session	VARCHAR (50),
	semester			VARCHAR (50),
	credit_Unit			INT,
	ca_score			VARCHAR (50),
	exam_score			VARCHAR (50),
	total_score			VARCHAR (50),
	grade				VARCHAR (50),
	grade_point			VARCHAR (50),
	result_status		VARCHAR (50),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)


--We are creating Table with the name academic.attendance
IF OBJECT_ID('performance.attendance', 'U') IS NOT NULL
DROP TABLE performance.attendance;		-- If table name exists drop it
CREATE TABLE performance.attendance (
	attendance_id			VARCHAR (50) NOT NULL,
	student_id				VARCHAR (50) NOT NULL,
	course_id				VARCHAR (50) NOT NULL,
	academic_session		VARCHAR (50),
	semester				VARCHAR (50),
	total_classes			INT,
	classes_attended		INT,
	classes_missed			INT,
	attendance_percentage	VARCHAR (50),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)


--We are creating Table with the name academic.study_habit
IF OBJECT_ID('performance.study_habits', 'U') IS NOT NULL
DROP TABLE performance.study_habits;		-- If table name exists drop it
CREATE TABLE performance.study_habits (
	study_record_id					VARCHAR (50) NOT NULL,
	student_id						VARCHAR (50) NOT NULL,
	academic_session				VARCHAR (50),
	semester						VARCHAR (50),
	study_hours_per_week			VARCHAR (50),
	library_visits_per_month		VARCHAR (50),
	assignment_completion_percent	VARCHAR (50),
	internet_access					VARCHAR (50),
	academic_support				VARCHAR (50),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)

--We are creating Table with the name academic.student_risk_assessment
IF OBJECT_ID('performance.student_risk_assessment', 'U') IS NOT NULL
DROP TABLE performance.student_risk_assessment;		-- If table name exists drop it
CREATE TABLE performance.student_risk_assessment(
	risk_id 						VARCHAR (50) NOT NULL,
	student_id						VARCHAR (50) not null,
	academic_session				VARCHAR (50),
	cgpa							VARCHAR (50),
	average_attendance_percentage	VARCHAR (50),
	failed_courses					VARCHAR (50),
	academic_risk_level				VARCHAR (50),
	recommended_action				VARCHAR (200),
	dwh_create_date		DATETIME2	DEFAULT GETDATE()
)
