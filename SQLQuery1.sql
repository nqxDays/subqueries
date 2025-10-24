create database Academy

use Academy 


create table faculties (
    id int identity primary key,
    name nvarchar(100) not null unique
);


create table departments (
    id int identity primary key,
    name nvarchar(100) not null unique,
    financing money not null default 0 check (financing >= 0),
    facultyid int not null,
    foreign key (facultyid) references faculties(id)
);


create table teachers (
    id int identity primary key,
    name nvarchar(max) not null,
    surname nvarchar(max) not null,
    salary money not null check (salary > 0),
    departmentid int not null,
    foreign key (departmentid) references departments(id)
);


create table groups (
    id int identity primary key,
    name nvarchar(10) not null unique,
    year int not null check (year between 1 and 5),
    departmentid int not null,
    foreign key (departmentid) references departments(id)
);


create table subjects (
    id int identity primary key,
    name nvarchar(100) not null unique
);


create table lectures (
    id int identity primary key,
    dayofweek int not null check (dayofweek between 1 and 7),
    lectureroom nvarchar(max) not null,
    subjectid int not null,
    teacherid int not null,
    foreign key (subjectid) references subjects(id),
    foreign key (teacherid) references teachers(id)
);


create table groupslectures (
    id int identity primary key,
    groupid int not null,
    lectureid int not null,
    foreign key (groupid) references groups(id),
    foreign key (lectureid) references lectures(id)
);




select count(*) as teacher_count
from teachers t
join departments d on t.departmentid = d.id
where d.name = 'Software Development';


select count(*) as lecture_count
from lectures l
join teachers t on l.teacherid = t.id
where t.name = 'Dave' and t.surname = 'McQueen';


select count(*) as lecture_count
from lectures
where lectureroom = 'D201';


select lectureroom, count(*) as lecture_count
from lectures
group by lectureroom;


select count(distinct gl.groupid) as student_count
from groupslectures gl
join lectures l on gl.lectureid = l.id
join teachers t on l.teacherid = t.id
where t.name = 'Jack' and t.surname = 'Underhill';


select avg(t.salary) as avg_salary
from teachers t
join departments d on t.departmentid = d.id
join faculties f on d.facultyid = f.id
where f.name = 'Computer Science';

select min(year) as min_students, max(year) as max_students
from groups;

select avg(financing) as avg_financing
from departments;


select t.name, t.surname, count(distinct l.subjectid) as subjects_count
from teachers t
join lectures l on l.teacherid = t.id
group by t.name, t.surname;


select dayofweek, count(*) as lecture_count
from lectures
group by dayofweek
order by dayofweek;


select l.lectureroom, count(distinct t.departmentid) as department_count
from lectures l
join teachers t on l.teacherid = t.id
group by l.lectureroom;


select f.name, count(distinct l.subjectid) as subject_count
from faculties f
join departments d on d.facultyid = f.id
join teachers t on t.departmentid = d.id
join lectures l on l.teacherid = t.id
group by f.name;


select t.name, t.surname, l.lectureroom, count(*) as lecture_count
from lectures l
join teachers t on l.teacherid = t.id
group by t.name, t.surname, l.lectureroom;
