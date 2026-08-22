USE employee_productivity_db;

CREATE TABLE dim_employees (
    EmployeeID      VARCHAR(10) PRIMARY KEY,
    EmployeeName    VARCHAR(100),
    Department      VARCHAR(50),
    Team            VARCHAR(30),
    Manager         VARCHAR(50),
    WorkMode        VARCHAR(20),
    JoinDate        DATE,
    AvailableDesks  INT
);

CREATE TABLE fact_attendance_productivity (
    RecordID            INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID           VARCHAR(10),
    Department            VARCHAR(50),
    Team                  VARCHAR(30),
    Manager               VARCHAR(50),
    WorkMode              VARCHAR(20),
    AttendanceDate         DATE,
    DeskBooked             TINYINT,
    HoursLogged            DECIMAL(4,1),
    MeetingHours           DECIMAL(4,1),
    ProjectsCompleted      INT,
    FOREIGN KEY (EmployeeID) REFERENCES dim_employees(EmployeeID)
);

USE employee_productivity_db;

DROP TABLE IF EXISTS fact_attendance_productivity;

CREATE TABLE fact_attendance_productivity (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID VARCHAR(10),
    Department VARCHAR(50),
    Team VARCHAR(30),
    Manager VARCHAR(50),
    WorkMode VARCHAR(20),
    AttendanceDate DATE,
    DeskBooked TINYINT,
    HoursLogged DECIMAL(4,1)
);

USE employee_productivity_db;

SELECT * FROM dim_employees;

SELECT * FROM fact_attendance_productivity;

SELECT Department, ROUND(SUM(DeskBooked)*100.0/COUNT(*),2) AS Utilization_Pct
FROM fact_attendance_productivity GROUP BY Department ORDER BY Utilization_Pct DESC;

SELECT WorkMode, ROUND(SUM(DeskBooked)*100.0/COUNT(*),2) AS Utilization_Pct,
       ROUND(AVG(HoursLogged),2) AS Avg_Hours_Logged
FROM fact_attendance_productivity GROUP BY WorkMode;

SELECT DATE_FORMAT(AttendanceDate,'%Y-%m') AS Month,
       COUNT(DISTINCT EmployeeID) AS ActiveEmployees,
       ROUND(AVG(HoursLogged),2) AS Avg_Hours, SUM(ProjectsCompleted) AS TotalProjects
FROM fact_attendance_productivity GROUP BY Month ORDER BY Month;

SELECT Department, COUNT(*) AS IdleDeskDays
FROM fact_attendance_productivity WHERE DeskBooked=1 AND HoursLogged<4
GROUP BY Department ORDER BY IdleDeskDays DESC;

SELECT Team, Department, ROUND(AVG(HoursLogged),2) AS Avg_Hours,
       SUM(ProjectsCompleted) AS TotalProjects,
       ROUND(SUM(ProjectsCompleted)/NULLIF(AVG(HoursLogged),0),3) AS ProductivityIndex
FROM fact_attendance_productivity GROUP BY Team, Department ORDER BY ProductivityIndex DESC;