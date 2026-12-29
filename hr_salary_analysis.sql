create DATABASE record;
use record;
CREATE TABLE DEPT(
    DEPTNO int PRIMARY KEY,
	DNAME VARCHAR(30), 
	LOC VARCHAR (30)
    );
Insert into DEPT (DEPTNO,DNAME,LOC) values (10,'ACCOUNTING','NEW YORK');
Insert into DEPT (DEPTNO,DNAME,LOC) values (20,'RESEARCH','DALLAS');
Insert into DEPT (DEPTNO,DNAME,LOC) values (30,'SALES','CHICAGO');
Insert into DEPT (DEPTNO,DNAME,LOC) values (40,'OPERATIONS','BOSTON');
Insert into DEPT (DEPTNO,DNAME,LOC) values (50,'IT','HYDERABAD');
commit;
select * from DEPT;



-- TABLE 2 
  CREATE TABLE EMP
   (
    EMPNO INT(10) PRIMARY KEY, 
	ENAME VARCHAR(30), 
	JOB VARCHAR (30), 
	MGR VARCHAR(5), 
	HIREDATE DATE, 
	SAL INT(6), 
	DEPTNO varchar(30) REFERENCES DEPT(DEPTNO)
   ) ;
DESC EMP;

Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7839,'KING','PRESIDENT',null,'1981-11-17',5000,10);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7698,'BLAKE','MANAGER',7839,'1981-05-01',2850,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7782,'CLARK','MANAGER',7839,'1981-06-09',2450,10);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7566,'JONES','MANAGER',7839,'1981-04-02',2975,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7788,'SCOTT','ANALYST',7566,'1981-04-19',3000,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7902,'FORD','ANALYST',7566,'1981-12-03',3000,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7369,'SMITH','CLERK',7902,'1981-12-17',50,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7499,'ALLEN','SALESMAN',7698,'1981-02-20',1600,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7521,'WARD','SALESMAN',7698,'1981-02-22',1250,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7654,'MARTIN','SALESMAN',7698,'1981-09-28',1250,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7844,'TURNER','SALESMAN',7698,'1981-09-08',1500,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7876,'ADAMS','CLERK',7788,'1981-05-23',1100,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7900,'JAMES','CLERK',7698,'1981-12-03',8005,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (7934,'MILLER','CLERK',7782,'1981-01-23',1300,40);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8001,'ANABELLE','CLERK',7698,'1981-12-03',5500,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8002,'OLIVE','CLERK',7698,'1981-12-03',5800,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8003,'OLIVE','CLERK',7698,'1981-12-03',5800,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8004,'KINGS','CLERK',7698,'1981-12-03',5800,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8005,'KINE','CLERK',7698,'1981-12-06',5800,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8006,'KILLEY','SALESMAN',7788,'1981-06-12',7500,null);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8007,'Jason','developer',7788,'1981-06-12',7500,null);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8008,'BIPLAB  ','CLERK',7788,'1981-07-12',8999,20);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8009,'BIPLAB','SALESMAN',7698,'1981-03-12',9000,30);
Insert into EMP (EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,DEPTNO) values (8010,'Jason','SALESMAN',7698,'1981-03-12',9000,30);

commit;

select * from EMP;
SELECT SAL FROM EMP WHERE EMPNO=7839;

-- ------------------------------------------------------------------------------------------------------------------------------- 
-- 1. Select all employee and salary who are earning more than employee 7839

select ENAME,SAL from EMP where SAL >(select SAL from EMP where EMPNO=7839); 

-- ----------------------------------------------------------------------------------------------------------------------------------
-- 2. Select employee name, salary, employee 7839 's salary for employess earning more than employee 7839

SELECT ENAME,SAL FROM EMP WHERE SAL>=(SELECT SAL FROM EMP WHERE EMPNO=7839);

 -- ----------------------------------------------------------------------------------------------------------------------------------
--  3.Select all detail of employee who belong to same department as employee 7839

SELECT DEPTNO FROM EMP WHERE EMPNO=7839;

SELECT * FROM EMP WHERE DEPTNO=(select DEPTNO FROM EMP WHERE EMPNO=7839);
 
 
-- ----------------------------------------------------------------------------------------------------------------------------------
  -- 4. Select all employee names, their salary and  average salary of all emplloyees who are earning more than the average salary

SELECT avg(SAL) FROM EMP AS AVERAGE_SAL ;
SELECT * FROM EMP;
SELECT ENAME,SAL, avg(SAL)  FROM EMP WHERE SAL>(select SAL>avg(SAL));


-- 5. Select all employee detail who are hired before BLAKE
SELECT * FROM EMP WHERE HIREDATE <(SELECT HIREDATE FROM EMP WHERE ENAME = 'BLAKE');

SELECT HIREDATE FROM EMP WHERE ENAME ='BLAKE';

#6. Select all employee name and salary who are earning more than BLAKE but less than KING

select ENAME,SAL FROM EMP WHERE SAL > (SELECT SAL FROM EMP WHERE ENAME ='BLAKE') AND SAL < (SELECT SAL FROM EMP WHERE ENAME ='KING');
select * from emp;
select * from dept;

select * from emp where ename='blake';

  #7. select all department numbers which has more number of employees than department 10
  

 
 SELECT COUNT(ENAME) , DEPTNO FROM EMP group by DEPTNO HAVING COUNT(ENAME)>(SELECT COUNT(ENAME ) FROM EMP WHERE DEPTNO=10);
 
#8. select department names which has more number of employees working than department 10 



# write a sql query to display 3rd highest salary using subquery;

select max(sal) from emp where sal<(select max(sal) from emp where sal);
select max(sal) from emp where sal<(select max(sal) from emp where sal<(select max(sal) from emp where sal));



  


 -- ----------------------------------------------------------------------------------------------------------------------------------
 -- ----------------------------------------------------------------------------------------------------------------------------------
 -- ----------------------------------------------------------------------------------------------------------------------------------





