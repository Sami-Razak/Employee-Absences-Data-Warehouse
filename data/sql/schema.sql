BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "ASFT" (
	"absence_id"	INT,
	"employee_id"	INT,
	"From_Date"	TEXT,
	"To_Date"	TEXT,
	"Absence_Type"	TEXT,
	"duration"	INT
);
CREATE TABLE IF NOT EXISTS "PSFT" (
	"Year"	,
	"Month"	,
	"employee_id"	INT,
	"Total_Absence_Days"	,
	"Total_Sick_Days"	,
	"month_start_date"	Date
);
CREATE TABLE IF NOT EXISTS "TFT" (
	"employee_id"	INTEGER,
	"absence_id"	INTEGER,
	"absence_date"	Text,
	"absence_type"	INTEGER,
	"duration"	INTEGER DEFAULT 1,
	"is_sick"	Integer,
	FOREIGN KEY("absence_date") REFERENCES "dim_time"("date"),
	FOREIGN KEY("absence_id") REFERENCES "absences"("absence_id"),
	FOREIGN KEY("employee_id") REFERENCES "dim_employees"("employee_id")
);
CREATE TABLE IF NOT EXISTS "dim_employees" (
	"employee_id"	INTEGER,
	"first_name"	TEXT,
	"last_name"	TEXT,
	"department"	TEXT,
	"position"	TEXT,
	"employment_date"	TEXT,
	"employment_type"	TEXT,
	PRIMARY KEY("employee_id")
);
CREATE TABLE IF NOT EXISTS "dim_time" (
	"date"	TEXT,
	"jahr"	INTEGER,
	"Month"	INTEGER,
	"Weekday"	TEXT,
	"Is_WorkDay"	INTEGER,
	"iso_date"	TEXT,
	PRIMARY KEY("date")
);
COMMIT;
