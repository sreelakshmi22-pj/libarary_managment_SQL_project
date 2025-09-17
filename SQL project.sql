create database project;
use project;

-- tables creation-- 

create table students(id int primary key ,name varchar(50) not null, 
email varchar(50),
 dob varchar(20) not null, 
gender varchar(10),
check(gender in ("male","female","others")));

create table course(course_id int primary key,
 course_name varchar(50),
 credit int);
 
 create table instructors(inst_id int primary key,
name varchar(50),
department varchar(50));

create table enrollment(stud_id int primary key,course_id int,grade int,foreign key(stud_id)references students(id));

create table course_instructors (course_id int, inst_id int,
	primary key(course_id, inst_id),
    foreign key (course_id) references course(course_id),
    foreign key (inst_id) references instructors(inst_id));
    
insert into students values(1,"pooja","pooja@gmail","2000-05-10","female"),(2,"reena","reena@gmail","1999-03-22","others"),
(3,"john","john@gmail","2000-05-12","male"),(4,"ram","ram@gmail","2002-10-01","male"),(5,"neena","neena@gmail","1999-03-22","female");
select * from students;

insert into course values(101,"malayalam",5),(102,"science",10),(103,"english",9),(104,"hindi",4),(105,"data science",10);
select * from course;

insert into instructors values(1,"bhama","malayalam"),(2,"ravi","science"),(3,"jeeva","english"),(4,"neena","hindi"),
(5,"namya","data science");
select * from instructors;

insert into enrollment values(1,101,10),(2,102,9),(3,103,8),(4,104,7),(5,105,10);
select * from enrollment;

insert into course_instructors values(101,1),(102,2),(103,3),(104,4),(105,5);
select * from course_instructors ;

-- Add new students-- 

insert into students values(6,"nani","nani@gmail","1999-02-01","others");
select * from students;
insert into students values(7,"aani","aani@gmail","1999-03-01","others");
select * from students;

-- add new course-- 

insert into course values(106,"maths",7);
insert into course values(107,"python",7);
select * from course;

-- add enrollments-- 

insert into enrollment values(6,106,6);
select * from enrollment;

-- update grade-- 

update enrollment set grade=11 where stud_id=1;
update enrollment set grade=21 where stud_id=2;
update enrollment set grade=31 where stud_id=3;
update enrollment set grade=41 where stud_id=4;
update enrollment set grade=51 where stud_id=5;
select * from enrollment;

-- Delete a course (only if no students are enrolled).-- 

delete from Course
where course_id = 107 and course_id not in 
(select distinct course_id from enrollment);
select * from course;

-- Find the students who scored above average in a specific course.-- 

select avg(grade) as "average grade" from enrollment where grade>20;
select name from students where id in (select stud_id from enrollment where grade>20);
select grade from enrollment;

-- List students not enrolled in any course.-- 

select name from students where id not in (select stud_id from enrollment );

-- Joins:-- 
-- List all students along with the courses they are enrolled in--

select students.id,students.name,enrollment.stud_id
from students inner join enrollment on students.id=enrollment.stud_id; 

select enrollment.stud_id,course.course_name
from enrollment inner join course on enrollment.course_id=course.course_id;

-- Show courses and their respective instructors.--

select course.course_name,instructors.name
from course inner join instructors on course.course_name=instructors.department;

-- Show instructor-wise average grades of students.-- 

select instructors.name, avg(enrollment.grade) as 'avrg_grade'
from instructors 
inner join course on instructors.department=course.course_name 
inner join enrollment on course.course_id=enrollment.course_id
group by instructors.name;

-- Top 3 students by average grade--
 
select students.name, avg(enrollment.grade) as avg_grade
from students
join enrollment on students.id = enrollment.stud_id
group by students.id, students.name
order by avg_grade desc
limit 3;


-- Courses with more than 5 students
-- 
select course.course_name,count(enrollment.stud_id) as "total_students"
from course
join enrollment on course.course_id = enrollment.course_id
group by course.course_id, course.course_name
having count(enrollment.stud_id) >=5;

select course.course_name,count(enrollment.stud_id) as "total_students"
from course
join enrollment on course.course_id = enrollment.course_id
group by course.course_id, course.course_name
having count(enrollment.stud_id) >=1;

-- Instructors teaching more than one course--
 
select instructors.name, count(course_instructors.course_id) as "total_courses"
from instructors 
join course_instructors on instructors.inst_id = course_instructors.inst_id
group by instructors.inst_id, instructors.name
having count(course_instructors.course_id) >1;

select instructors.name, count(course_instructors.course_id) as "total_courses"
from instructors 
join course_instructors on instructors.inst_id = course_instructors.inst_id
group by instructors.inst_id, instructors.name
having count(course_instructors.course_id) >=1;

-- Students enrolled in all courses-- 

select students.name
from students 
where not exists 
(select course.course_id
    from course
    where not exists
    (select enrollment.stud_id
        from enrollment
        where enrollment.course_id = course.course_id and enrollment.stud_id = students.id));








