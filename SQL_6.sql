-- Assignment 

-- creating the dept table
CREATE TABLE dept (
    deptno INT PRIMARY KEY,
    dname VARCHAR(50) NOT NULL,
    loc VARCHAR(50)
);

-- inserting the values in to the dept table
INSERT INTO dept (deptno, dname, loc)
VALUES
(10, 'Python', 'Bangalore'),
(20, 'Java', 'Chennai'),
(30, 'Data Engineer', 'Hyderabad'),
(40, 'Data Analyst', 'Pune');

CREATE TABLE emp (
    empno INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    job VARCHAR(50),
    mgr INT,
    sal DECIMAL(10,2),
    comm DECIMAL(10,2),
    hiredate DATE,
    deptno INT,
	FOREIGN KEY (deptno)
	REFERENCES dept(deptno)
);

INSERT INTO emp
(empno, first_name, last_name, age, job, mgr, sal, comm, hiredate, deptno)
VALUES
(1001, 'Namitha', 'N S', 22, 'Python Developer', NULL, 15000, NULL, '2020-01-10', 10),
(1002, 'Likitha', 'M', 23, 'Python Developer', 1001, 16000, 500, '2020-06-15', 10),
(1003, 'Gagana', 'BM', 22, 'Java Developer', 1001, 17000, NULL, '2021-02-01', 20),
(1004, 'Apeksha', 'I', 23, 'Java Developer', 1003, 18000, 1000, '2021-08-20', 20),
(1005, 'Ullasgouda', 'V Patil', 24, 'Data Engineer', 1003, 19000, NULL, '2022-03-15', 30),
(1006, 'Chaya', 'T', 22, 'Data Engineer', 1005, 20000, 750, '2022-09-10', 30),
(1007, 'Sushma', 'G', 23, 'Data Analyst', 1005, 21000, NULL, '2023-01-05', 40),
(1008, 'Sanket', 'S Gowdar', 24, 'Data Analyst', 1007, 22000, 1200, '2023-05-25', 40),
(1009, 'Rohini', '', 22, 'Python Developer', 1001, 23000, NULL, '2023-11-12', 10),
(1010, 'Shashank', 'M M', 23, 'Python Developer', 1009, 24000, 800, '2024-02-18', 10),
(1011, 'Swaroop', 'M Y', 24, 'Java Developer', 1003, 25000, NULL, '2024-04-22', 20),
(1012, 'Shaik Mohammed', 'Irfan', 23, 'Java Developer', 1011, 26000, 1500, '2024-07-14', 20),
(1013, 'Nayana', 'M', 22, 'Data Engineer', 1005, 27000, NULL, '2024-10-30', 30),
(1014, 'Varsha', 'R', 23, 'Data Engineer', 1013, 28000, 900, '2025-01-16', 30),
(1015, 'Gowtham', 'N M', 24, 'Data Analyst', 1007, 29000, NULL, '2025-03-21', 40),
(1016, 'Chidanand', 'M', 22, 'Data Analyst', 1015, 30000, 1100, '2025-05-11', 40),
(1017, 'Malay', 'Bhushan', 23, 'Python Developer', 1001, 31000, NULL, '2025-07-19', 10),
(1018, 'Soubhagya', '', 22, 'Java Developer', 1011, 32000, 600, '2025-09-08', 20),
(1019, 'Suhas', 'D', 24, 'Data Engineer', 1013, 33000, NULL, '2025-11-25', 30),
(1020, 'Bhavana', 'Bhargavi', 23, 'Data Analyst', 1007, 34000, 1300, '2026-01-12', 40),
(1021, 'Sindhu', 'KV', 22, 'Python Developer', 1017, 35000, NULL, '2026-04-17', 10),
(1022, 'Naveen', 'Kumar A', 23, 'Java Developer', 1018, 36000, 2000, '2026-08-23', 20);

select * from emp;

INSERT INTO emp
(empno, first_name, last_name, age, job, mgr, sal, comm, hiredate, deptno)
VALUES
(1023, 'Anitha', 'Rao', 24, 'Python Developer', 1025, 32000, 3000, '2021-02-10', 10),
(1025, 'Suresh', 'Kumar', 35, 'Manager', NULL, 85000, 10000, '2019-05-15', 10),
(1027, 'Meghana', 'Shetty', 26, 'Java Developer', 1025, 45000, NULL, '2022-07-20', 20),
(1029, 'Karthik', 'Reddy', 29, 'Data Engineer', 1031, 65000, 5000, '2020-03-12', 30),
(1031, 'Deepa', 'Patil', 34, 'Manager', NULL, 95000, 12000, '2018-06-25', 30),
(1033, 'Naveen', 'Sharma', 23, 'Tester', 1025, 28000, 2000, '2023-08-14', 10),
(1035, 'Pavithra', 'Rao', 27, 'Data Analyst', 1031, 38000, NULL, '2022-11-05', 40),
(1037, 'Darshan', 'Kumar', 31, 'Java Developer', 1031, 52000, 4000, '2021-09-18', 20),
(1039, 'Bhavana', 'Singh', 25, 'Python Developer', 1025, 35000, NULL, '2024-01-10', 10),
(1041, 'Vikram', 'Das', 28, 'Data Analyst', 1031, 42000, 3000, '2023-04-22', 40),

(1024, 'Sneha', 'Reddy', 26, 'Tester', 1025, 30000, NULL, '2022-02-15', 10),
(1026, 'Rahul', 'Sharma', 30, 'Java Developer', 1031, 48000, 5000, '2021-06-12', 20),
(1028, 'Divya', 'Kumar', 24, 'Python Developer', 1025, 33000, 2000, '2023-03-20', 10),
(1030, 'Arjun', 'Patil', 32, 'Data Engineer', 1031, 70000, 8000, '2020-10-11', 30),
(1032, 'Pooja', 'Rao', 27, 'Data Analyst', 1031, 39000, NULL, '2022-12-08', 40),
(1034, 'Manoj', 'Shetty', 36, 'Manager', NULL, 90000, 10000, '2019-01-25', 20),
(1036, 'Kavya', 'Sharma', 23, 'Tester', 1034, 27000, 1500, '2024-05-16', 20),
(1038, 'Ajay', 'Reddy', 29, 'Python Developer', 1025, 41000, NULL, '2021-08-19', 10),
(1040, 'Nithya', 'Kumar', 26, 'Java Developer', 1034, 46000, 3500, '2023-09-14', 20),
(1042, 'Chethan', 'Rao', 33, 'Data Engineer', 1031, 68000, 6000, '2020-12-10', 30);

