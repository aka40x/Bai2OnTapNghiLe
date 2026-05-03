create database if not exists edu_db;
use edu_db;

create table teachers (
    teacher_id int auto_increment primary key,
    full_name varchar(100) not null,
    email varchar(100)
);

create table courses (
    course_id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    foreign key (teacher_id) references teachers(teacher_id)
);

create table students (
    students_id int auto_increment primary key,
    full_name varchar(100) not null,
    date_of_birth date
);

create table enrollments (
    enrollment_id int auto_increment primary key,
    student_id int,
    course_id int,
    score decimal(5,2),
    foreign key (student_id) references students(students_id),
    foreign key (course_id) references courses(course_id)
);

insert into teachers (full_name,email) values
('Nguyen Van A','a@gmail.com'),
('Tran Thi B','b@gmail.com'),
('Le Van C','c@gmail.com');

insert into courses (course_name,teacher_id) values
('Lập trình Web',1),
('Cơ sở dữ liệu',2),
('Java cơ bản',3),
('Python nâng cao',null),
('Thiết kế hệ thống',1);

insert into students (full_name,date_of_birth) values
('Pham Van D','2005-03-12'),
('Hoang Thi E','2004-07-21'),
('Nguyen Van F','2005-11-05'),
('Tran Van G','2003-09-10'),
('Le Thi H','2005-01-01');

insert into enrollments (student_id,course_id,score) values
(1,1,8.5),
(1,2,7.0),
(2,1,9.0),
(3,1,6.5),
(3,3,8.0),
(4,2,7.5),
(5,4,9.5);

select 
    c.course_id,
    c.course_name,
    t.full_name as teacher_name
from courses c
left join teachers t on c.teacher_id = t.teacher_id;

select *
from students
where year(date_of_birth) = 2005;

select 
    s.full_name,
    s.students_id as student_id,
    e.score
from enrollments e
join students s on s.students_id = e.student_id
join courses c on c.course_id = e.course_id
where c.course_name = 'Lập trình Web'
order by e.score desc;

select 
    s.full_name as student_name,
    c.course_name,
    t.full_name as teacher_name
from enrollments e
join students s on s.students_id = e.student_id
join courses c on c.course_id = e.course_id
left join teachers t on c.teacher_id = t.teacher_id;