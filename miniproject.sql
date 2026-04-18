create database student_management;
use student_management;

create table student(
    student_id int auto_increment primary key,
    fullName varchar(50) not null,
    dateOfBirth date not null ,
    email varchar(50) unique not null
);

create table instructor(
    teacher_id int auto_increment primary key,
    fullName varchar(50) not null,
    email varchar(50) unique not null
);

create table course(
    course_id int auto_increment primary key,
    name varchar(50) not null,
    description varchar(255),
    total_sessions int not null,
    instructor_id int not null,
    foreign key (instructor_id) references instructor(teacher_id)
);

-- bằng ghi lại việc sinh viên đăng ký khóa học
create table enrollment(
    enrollment_id int auto_increment primary key,
    student_id int not null ,
    course_id int not null ,
    UNIQUE (student_id, course_id), -- 1 hs ko đc đk 1 khóa 2 lần
    enroll_date date default (current_date),
    foreign key(student_id) references student(student_id)  on delete cascade,
    foreign key(course_id) references course(course_id)  on delete cascade
);

create table result(
    result_id int auto_increment primary key,
    student_id int,
    course_id int,
    mid_score decimal(4,2) check(mid_score>=0.00 and mid_score<=10.00),
    final_score decimal(4,2) check(final_score>=0.00 and final_score<=10.00),
    UNIQUE (student_id, course_id),
    foreign key(student_id) references student(student_id)  on delete cascade,
    foreign key(course_id) references course(course_id) on delete cascade
);
insert into  student (fullName,dateOfBirth,email)
values 
('Nguyễn Văn A', '2003-01-10', 'a@gmail.com'),
('Trần Thị B', '2003-02-15', 'b@gmail.com'),
('Lê Văn C', '2002-05-20', 'c@gmail.com'),
('Phạm Thị D', '2004-07-12', 'd@gmail.com'),
('Hoàng Văn E', '2003-09-30', 'e@gmail.com');
insert into instructor (fullName, email) 
values
('Thầy Minh', 'minh@gmail.com'),
('Cô Lan', 'lan@gmail.com'),
('Thầy Hùng', 'hung@gmail.com'),
('Cô Anh', 'anh@gmail.com'),
('Thầy Tuấn', 'tuan@gmail.com');
insert into course (name, description, total_sessions, instructor_id)
 values
('SQL Cơ Bản', 'Học SQL từ đầu', 10, 1),
('Java Core', 'Lập trình Java cơ bản', 15, 2),
('Web Cơ Bản', 'HTML CSS JavaScript', 12, 3),
('Python Cơ Bản', 'Python cho người mới', 14, 4),
('Cấu Trúc Dữ Liệu', 'Cơ bản đến nâng cao', 18, 5);
insert into enrollment (student_id, course_id, enroll_date)
 values
(1, 1, '2026-01-01'),
(1, 2, '2026-01-02'),
(2, 1, '2026-01-03'),
(2, 3, '2026-01-04'),
(3, 4, '2026-01-05'),
(4, 2, '2026-01-06'),
(5, 5, '2026-01-07');
insert into result (student_id, course_id, mid_score, final_score) 
values
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 8.5),
(2, 3, 7.0, 6.5),
(3, 4, 9.0, 8.0),
(4, 2, 5.5, 6.0),
(5, 5, 8.5, 9.0);
update student
set email="DuongAnh@gmail.com"
where student_id=1;
update course
set description ='Học các câu lệnh SQL'
where course_id=1;
update result
set final_score=9.5
where student_id=1 and course_id=1;
delete from enrollment where student_id=1 and course_id=1;
delete from result where student_id=1 and course_id=1;
SELECT * FROM student;
SELECT * FROM instructor;
SELECT * FROM course;
select 
	e.enrollment_id,
    s.fullName AS student_name,
    c.name AS course_name,
    e.enroll_date
    from enrollment e
    join student s on e.student_id= s.student_id
    join  course c on e.course_id= c.course_id;
select 
	r.result_id,
	s.fullName AS student_name,
    c.name AS course_name,
    r.mid_score,
    r.final_score
    from result r 
    join  student s on r.student_id= s.student_id
    join  course c on r.course_id= c.course_id;