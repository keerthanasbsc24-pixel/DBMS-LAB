create database Tutorial1;
use Tutorial1;
create table clg_student(
    StudentID int primary key,
    FirstName varchar(50),
    Email varchar(100)
);
create table Professors (
    ProfessorID int primary key,
    FirstName varchar(50),
    Salary decimal(10, 2)
);
create table Courses (
    CourseID int primary key,
    CourseName varchar(100)
);     
insert into clg_student values
(48, "Keerthana", "R", "keer@gmail.com", 9988776655),
(49, "Manasa", "S", "mansi@gmail.com", 9786756453),
(50, "Bhumika", "R", "bhoomi@gmail.com", 9567846345);
select * from clg_student;

alter table clg_student
add PhoneNumber varchar(15);

alter table Courses
modify CourseName varchar(150);

alter table  Professors
drop column Salary;