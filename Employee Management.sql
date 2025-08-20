
#------------------------------------ELEVATE LABS FINAL PROJECT-------------------------------------------

#Database Initialization
CREATE DATABASE ELEVATELABS_FINAL_PROJECT;
USE ELEVATELABS_FINAL_PROJECT;

#View All Employee Records
SELECT * FROM EMPLOYEE_DATA;
/*
3427	Uriah	Bridges	2019-09-20		Production Technician I	Peter Oneill	uriah.bridges@bilearner.com	CCDR	Active	Contract	Zone C	Temporary	Unk		Production       	Finance & Accounting	2019-09-20	MA	Accounting	Female	34904	White	Widowed	Fully Meets	4
3428	Paula	Small	2023-02-11		Production Technician I	Renee Mccormick	paula.small@bilearner.com	EW	Active	Contract	Zone A	Part-Time	Unk		Production       	Aerial	2023-02-11	MA	Labor	Male	6593	Hispanic	Widowed	Fully Meets	3
3429	Edward	Buck	2018-12-10		Area Sales Manager	Crystal Walker	edward.buck@bilearner.com	PL	Active	Full-Time	Zone B	Part-Time	Unk		Sales	General - Sga	2018-12-10	MA	Assistant	Male	2330	Hispanic	Widowed	Fully Meets	4
3430	Michael	Riordan	2021-06-21		Area Sales Manager	Rebekah Wright	michael.riordan@bilearner.com	CCDR	Active	Contract	Zone A	Full-Time	Unk		Sales	Finance & Accounting	2021-06-21	ND	Clerk	Male	58782	Other	Single	Fully Meets	2
3431	Jasmine	Onque	2019-06-29		Area Sales Manager	Jason Kim	jasmine.onque@bilearner.com	TNS	Active	Contract	Zone A	Temporary	Unk		Sales	General - Con	2019-06-29	FL	Laborer	Female	33174	Other	Married	Fully Meets	3
3432	Maruk	Fraval	2020-01-17		Area Sales Manager	Sheri Campos	maruk.fraval@bilearner.com	BPC	Active	Contract	Zone B	Full-Time	Unk		Sales	Field Operations	2020-01-17	CT	Driver	Male	6050	Black	Married	Fully Meets	3
3433	Latia	Costa	2022-04-06	2023-07-03	Area Sales Manager	Jacob Braun	latia.costa@bilearner.com	WBL	Active	Full-Time	Zone B	Temporary	Involuntary	Me see picture nature degree benefit.	Sales	General - Eng	2022-04-06	CA	Technician	Female	90007	Hispanic	Divorced	Exceeds	4
3434	Sharlene	Terry	2020-11-06	2023-01-29	Area Sales Manager	Tracy Marquez	sharlene.terry@bilearner.com	CCDR	Active	Contract	Zone C	Full-Time	Involuntary	Blue community type skill story.	Sales	Engineers	2020-11-06	OR	Engineer	Female	97756	White	Divorced	Fully Meets	2
3435	Jac	McKinzie	2018-08-18		Area Sales Manager	Sharon Becker	jac.mckinzie@bilearner.com	NEL	Active	Contract	Zone B	Part-Time	Unk		Sales	Executive	2018-08-18	TX	Executive Assistant	Male	78789	Black	Widowed	Exceeds	3
3436	Joseph	Martins	2022-01-21	2023-06-29	Area Sales Manager	George Jenkins	joseph.martins@bilearner.com	BPC	Active	Part-Time	Zone B	Temporary	Resignation	Summer personal bag.	Sales	Engineers	2022-01-21	TX	Engineer	Male	78207	Asian	Widowed	Fully Meets	5

*/

#Format Start Dates to YYYY-MM-DD
UPDATE EMPLOYEE_DATA SET StartDate = DATE_FORMAT(STR_TO_DATE(StartDate, '%d-%b-%y'), '%Y-%m-%d');

#Disable Safe Update Mode
SET SQL_SAFE_UPDATES = 0;

#Clean and Format Exit Dates
UPDATE EMPLOYEE_DATA SET ExitDate = CASE WHEN ExitDate IS NOT NULL AND ExitDate != '' THEN DATE_FORMAT(STR_TO_DATE(ExitDate, '%d-%b-%y'), '%Y-%m-%d') ELSE NULL END;

#Infer and Format Date of Birth
UPDATE EMPLOYEE_DATA SET DOB = CASE WHEN StartDate REGEXP '^[0-9]{2}-[A-Za-z]{3}-[0-9]{2}$' THEN DATE_FORMAT(STR_TO_DATE(StartDate, '%d-%b-%y'), '%Y-%m-%d') WHEN StartDate REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN StartDate ELSE NULL END;

#Fix Column Name Encoding Issue
ALTER TABLE EMPLOYEE_DATA RENAME COLUMN ï»¿EmpID TO EmpId;

#Find Most Recent Joiner
SELECT FirstName, StartDate FROM EMPLOYEE_DATA WHERE StartDate = (SELECT MAX(StartDate) FROM EMPLOYEE_DATA);

#List Active Employees with Full Name
SELECT EMPID, CONCAT_WS(" ", FIRSTNAME, LASTNAME) AS EMP_NAME FROM EMPLOYEE_DATA WHERE EmployeeStatus = 'Active';
/*
Victoria	2023-08-06
Emmalee	2023-08-06
*/

#Show Employees Who Have Exited
SELECT FIRSTNAME, EXITDATE FROM EMPLOYEE_DATA WHERE EXITDATE IS NOT NULL;

#Pivot First Names by PayZone
WITH cte AS ( SELECT FirstName, PayZone, ROW_NUMBER() OVER (PARTITION BY PayZone ORDER BY FirstName) AS par FROM EMPLOYEE_DATA ) SELECT MIN(IF(PayZone = "Zone A", FirstName, NULL)) AS 'Zone A', MIN(IF(PayZone = "Zone B", FirstName, NULL)) AS 'Zone B', MIN(IF(PayZone = "Zone C", FirstName, NULL)) AS 'Zone C' FROM cte GROUP BY par;
/*
Latia	2023-07-03
Sharlene	2023-01-29
Joseph	2023-06-29
Dheepa	2019-11-04
Bartholemew	2022-11-27
Xana	2023-02-17
Kaylah	2022-06-16
Kristen	2023-05-12
Bobby	2022-02-04
Mariela	2023-06-18
*/

#List Full-Time Employees
SELECT CONCAT_WS(" ", FIRSTNAME, LASTNAME) AS FULL_TIME_EMP FROM EMPLOYEE_DATA WHERE EmployeeClassificationType = 'Full-Time';
/*
Michael Riordan
Maruk Fraval
Sharlene Terry
Xana Potts
Kaylah Moon
Reid Park
Carlee French
Leon Beard
Cory Robinson
Saniya Yu
*/

#Count of Male Employees
SELECT COUNT(FIRSTNAME) AS MALE_EMP FROM EMPLOYEE_DATA WHERE GenderCode = 'Male';
#1318

#Count of Female Employees
SELECT COUNT(FIRSTNAME) AS FEMALE_EMP FROM EMPLOYEE_DATA WHERE GenderCode = 'FEMale';
#1682


#List Top-Rated Employees
SELECT CONCAT_WS(" ", FIRSTNAME, LASTNAME) AS BEST_PER_EMP FROM EMPLOYEE_DATA WHERE `Current Employee Rating`= 5;

/*
Joseph Martins
Myriam Givens
Gerald Preston
James Duke
Jaiden Johnson
Lennon Buchanan
Hugo Clay
Aspen Bentley
Maci Frost
Aidan Harding
*/


SELECT * FROM EMPLOYEE_DATA;

#List Active Sales Employees
SELECT FIRSTNAME FROM EMPLOYEE_DATA  WHERE DepartmentType='Sales' AND  EmployeeStatus='Active';
/*
Edward
Michael
Jasmine
Maruk
Latia
Sharlene
Jac
Joseph
Myriam
Dheepa
*/

#Retrieve Employees Who Joined Within a Date Range
SELECT EMPID  ,CONCAT_WS(" ", FIRSTNAME, LASTNAME) AS EMP_NAME
FROM EMPLOYEE_DATA  
WHERE StartDate BETWEEN '2018-08-18' AND '2019-09-20';
/*
3427	Uriah Bridges
3429	Edward Buck
3431	Jasmine Onque
3435	Jac McKinzie
3441	Prater Jeremy
3442	Kaylah Moon
3461	Lincoln Compton
3462	Aliana Nolan
3464	James Duke
3468	Valentin Reilly
*/
