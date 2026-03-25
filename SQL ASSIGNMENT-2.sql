create table Employee
(
   Employee_ref_id int primary key,
   First_name varchar(30),
   Last_name varchar(30),
   Salary int,
   Joining_date datetime,
   Department varchar(30)
);

insert into Employee
values
(1,'Anika','Arora',100000,'2020-02-14 9:00:00','HR'),
(2,'Veena','Verma',80000,'2011-06-15 9:00:00','Admin'),
(3,'Vishal','Singhal',300000,'2020-02-16 9:00:00','HR'),
(4,'Sushanth','Singh',500000,'2020-02-17 9:00:00','Admin'),
(5,'Bhupal','Bhati',500000,'2011-06-18 9:00:00','Admin'),
(6,'Dheeraj','Diwan',200000,'2011-06-19 9:00:00','Account'),
(7,'Karan','Kumar',75000,'2020-01-14 9:00:00','Account'),
(8,'Chandrika','Chauhan',90000,'2011-04-15 9:00:00','Admin');


create table Employee_Title
(
  Employee_ref_id int primary key,
  Employee_Title varchar(30),
  Affective_Date datetime
);

insert into Employee_Title
values
(1,'Manager','2016-02-20 0:00:00'),
(2,'Executive','2016-06-11 0:00:00'),
(8,'Executive','2016-06-11 0:00:00'),
(5,'Manager','2016-06-11 0:00:00'),
(4,'Asst.Manager','2016-06-11 0:00:00'),
(7,'Executive','2016-06-11 0:00:00'),
(6,'Lead','2016-06-11 0:00:00'),
(3,'Lead','2016-06-11 0:00:00');


create table Employee_Bonus
(
 Employee_ref_id int,
 Bonus_Amount int,
 Bonus_Date datetime,

 CONSTRAINT fk_Employee
    FOREIGN KEY (Employee_ref_id)
    REFERENCES Employee(Employee_ref_id)

)

insert into Employee_Bonus
values
(1,5000,'2020-02-16 0:00:00'),
(2,3000,'2011-06-16 0:00:00'),
(3,4000,'2020-02-16 0:00:00'),
(1,4500,'2020-02-16 0:00:00'),
(2,3500,'2011-06-16 0:00:00');


select * from Employee;

select * from Employee_Title;

select * from Employee_Bonus;

-------------------------------------------------------------------------------------------------------------
1)--Question 1:
  --Display the FIRST_NAME from the Employee Table using the alias name as Employee_name.
 
 SELECT First_name as Employee_name FROM Employee;

 -------------------------------------------------------------------------------------------------------------
2)--Question 2:
  --Display LAST_NAME from the Employee Table in upper case.

  SELECT UPPER(Last_name) AS LAST_NAME FROM Employee;

  ------------------------------------------------------------------------------------------------------------
3)--Question 3:
  --Display unique values of DEPARTMENT from the Employee Table.

  SELECT DISTINCT(Department) AS UNIQUE_DEPARTMENT FROM Employee;

  -------------------------------------------------------------------------------------------------------------
4)--Question 4:
  --4. Display the first three characters of LAST_NAME from the Employee Table.

  SELECT SUBSTRING(Last_name,1,3) First_three_of_LAST_NAME FROM Employee;

  -------------------------------------------------------------------------------------------------------------
5)--Question 5:
  --Display the unique values of DEPARTMENT from the Employee Table and
  --print its length.

  SELECT DISTINCT(Department),len(Department) as Department_Length FROM Employee;

  -------------------------------------------------------------------------------------------------------------
6)--Question 5:
  --Display the FIRST_NAME and LAST_NAME from the Employee Table into a single column as FULL_NAME. 
  --A space char should separate them.

  SELECT First_name AS FIRT_NAME,Last_name AS LAST_NAME,(First_name+' '+Last_name) as FULL_NAME FROM Employee;

  ------------------------------------------------------------------------------------------------------------
7)--Question 7:
  --Display all employee details from the Employee Table order by FIRST_NAME ascending.

  SELECT * FROM Employee
  ORDER BY First_name asc;

  -------------------------------------------------------------------------------------------------------------
8)--Question 8:
  --Display all employee details ordered by FIRST_NAME ascending and DEPARTMENT descending.

  SELECT * FROM Employee
  ORDER BY First_name ASC,Department DESC;

  -------------------------------------------------------------------------------------------------------------
9)--Question 9:
  --Display details of employees with the first name as “VEENA '' and “KARAN” from the Employee Table.

  SELECT * FROM Employee
  WHERE First_name='Veena' OR First_name='Karan';

  -------------------------------------------------------------------------------------------------------------
10)--Question 10:
   --Display details of employees with DEPARTMENT name as “Admin”.

   SELECT * FROM Employee
   WHERE Department='Admin';

   -------------------------------------------------------------------------------------------------------------
11)--Question 11:
   --Display details of the employees whose FIRST_NAME contains ‘V’.

   SELECT * FROM Employee
   WHERE First_name LIKE '%V%';

   -------------------------------------------------------------------------------------------------------------
12)--Question 12:
   --Display details of the employees whose salary lies between 100000 and 500000.

   SELECT * FROM Employee
   WHERE Salary BETWEEN 100000 AND 500000;

   -------------------------------------------------------------------------------------------------------------
13)--Question 13:
   --Display details of the employees who have joined in February, 2020.

   SELECT * FROM Employee
   WHERE Joining_date>='2020-02-01 00:00:00' AND Joining_date<='2020-02-28 23:59:59';

   -------------------------------------------------------------------------------------------------------------
14)--Question 14:
   --Display employee names with salaries >= 50000 and <= 100000.

   SELECT First_name,Last_name,Salary FROM Employee
   WHERE Salary BETWEEN 50000 AND 100000;

   -------------------------------------------------------------------------------------------------------------
15)--Question 15:
   --Display the number of employees for each department in descending order.

   SELECT Department,count(Employee_id) AS Number_of_Employees FROM Employee
   GROUP BY Department
   ORDER BY count(Employee_id) DESC;

   -------------------------------------------------------------------------------------------------------------
16)--Question 16:
   --Display details of employees who are also managers.

   SELECT * FROM Employee_Title
   WHERE Employee_Title='Manager';

   -------------------------------------------------------------------------------------------------------------
17)--Question 17:
   --Display duplicate records having matching data in some fields of a table.

    SELECT Employee_ref_id,Employee_Title,Affective_Date,COUNT(*) AS total
    FROM Employee_Title
    GROUP BY Employee_ref_id,Employee_Title,Affective_Date
    HAVING COUNT(*)>1;

    ------------------------------------------------------------------------------------------------------------
18)--Question 18:
   --Display only odd rows from a table.

   SELECT * FROM
   (
    SELECT *,
    ROW_NUMBER() OVER(ORDER BY Employee_ref_id ASC) AS ROW_COLUMN
    FROM Employee
   ) AS TEMP_TABLE

   WHERE ROW_COLUMN % 2=1;

-----------------------------------------------------------------------------------------------------------------
19)--Question 19:
   --Clone a new table from the Employee Table.

   SELECT * FROM
   (
    SELECT *
    FROM Employee
   ) AS TEMP_TABLE

   --------------------------------------------------------------------------------------------------------------
20)--Question 20:
   --Display the top 2 highest salaries from the table.

   SELECT * FROM
   (
     SELECT Salary,
     DENSE_RANK() OVER(ORDER BY Salary DESC) AS TOP_SALARY
     FROM Employee
   )
   AS TEMP_DATA

   WHERE TOP_SALARY<=2;

   ----------------------------------------------------------------------------------------------------------------
21)--Question 21:
   --Display the list of employees with the same salary.

 SELECT *
FROM Employee
WHERE Salary IN (
    SELECT Salary
    FROM Employee
    GROUP BY Salary
    HAVING COUNT(*) > 1
);
 
 -------------------------------------------------------------------------------------------------------------------
22)--Question 22:
   --Display the second highest salary from the table.

   SELECT MAX(Salary) as Second_highest FROM Employee
   WHERE Salary<(SELECT MAX(Salary) FROM Employee);

   -----------------------------------------------------------------------------------------------------------------
23)--Question 23:
   --Display the first 50% records from a table.

   SELECT TOP 50 percent * FROM Employee;

   ----------------------------------------------------------------------------------------------------------------
24)--Question 24:
   --Display the departments that have less than 4 people in it.

   SELECT Department FROM Employee 
   WHERE Department IN
   (SELECT Department FROM Employee
   GROUP BY Department
   HAVING COUNT(*)>3);

   ---------------------------------------------------------------------------------------------------------------
25)--Question 25:
   --Display all departments along with the number of people in there.

   SELECT Department,COUNT(*) AS Total_People FROM Employee
   GROUP BY Department;

   --------------------------------------------------------------------------------------------------------------
26)--Question 26:
   --Display the name of employees having the highest salary in each Department
    
    SELECT *
    FROM 
    (
      SELECT First_name,Last_name,Department,Salary,
      RANK() OVER(PARTITION by Department ORDER BY Salary DESC) AS RANKING
      FROM Employee
    ) AS TEMP_TE
    WHERE RANKING=1;

    ------------------------------------------------------------------------------------------------------------
 27)--Question 27:
    --Display the names of employees who earn the highest salary.

    SELECT First_name,Last_name,Salary FROM
    Employee
    WHERE Salary = (SELECT MAX(Salary) FROM Employee)

    ------------------------------------------------------------------------------------------------------------
28)--Question 28:
   --Display the average salaries for each department.

   SELECT Department,AVG(Salary) AS AVERAGE_SALARY
   FROM Employee
   GROUP BY Department;

   ---------------------------------------------------------------------------------------------------------------
29)--Question 29:
   --Display the name of the employee who got the maximum bonus.

   WITH BONUS_DATA AS
   (
   SELECT E.First_name,E.Last_name,SUM(EB.Bonus_Amount) AS Total_Bonus
   FROM Employee AS E
   INNER JOIN Employee_Bonus AS EB
   ON E.Employee_ref_id=EB.Employee_ref_id
   GROUP BY E.Employee_ref_id, E.First_name, E.Last_name
   )

   SELECT First_name,Last_name,Total_Bonus FROM BONUS_DATA
   WHERE Total_Bonus=(SELECT MAX(Total_Bonus) FROM BONUS_DATA)

   ---------------------------------------------------------------------------------------------------------------
30)--Question 30:
   --Display the first name and title of all the employees.

   SELECT E.First_name,ET.Employee_Title FROM Employee AS  E
   INNER JOIN Employee_Title AS ET
   ON E.Employee_ref_id=ET.Employee_ref_id

   ---------------------------------------------------------------------------------------------------------------


   


      



  




   








   
















 





