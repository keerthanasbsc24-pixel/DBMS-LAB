Create Database UniDB;
Use UniDB;
Create table Department (
DeptID int primary key,
DeptName varchar (15));
Create table Student (
USN varchar (20) primary key,
SName varchar (50) not null,
DeptID int,
DOB date,
foreign key (DeptID) references Department(DeptID));
show databases;
Desc Department;
desc student;
Create table coursereg (
USN varchar (20),
courseid varchar (10),
primary key (USN, courseid));

alter table coursereg
add column semester int;
alter table coursereg
add constraint foreign key(USN) references Student(USN);
alter table coursereg
add constraint foreign key(courseid) references Course(courseid);
create table marks(
USN varchar (20),
CourseID varchar(10),
score int,
foreign key (USN) references Student(USN),
foreign key (courseid) references course(courseid));
create table Course (
CourseID varchar(10) Primary key,
CourseName varchar(20) not null,
Credits INT,
DeptID INT,
foreign key (DeptID) references Department(DeptID));
INSERT INTO Department Values
(1,"Phy"),
(2, "CS");
INSERT INTO Student Values
("24BSC101","Ravi Kumar",1,"2002-05-12"),
("24BSC102","Anitha Sharma",1,"2002-05-12");
INSERT INTO Course Values
("CS201","Quantum Mechanics",4,1),
("CS202","Database System",3,2);
INSERT INTO Coursereg Values
("24BSC101","CS201",1),
("24BSC102","CS202",2);
desc Coursereg;
INSERT INTO Marks Values
("24BSC101","CS201",87);

select * from Student;
select * from Department;
select * from coursereg;
select * from marks;
select * from course;
