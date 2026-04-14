create database studentManagement;
use studentManagement;

create table students(
student_id int primary key auto_increment,
student_name varchar(50),
student_gender enum("M","F"),
student_contact varchar(30),
student_email varchar(50)
);
alter table students
add subject_id int;
alter table students
drop subject_id;
select * from students;
create table subjects(
subject_id int primary key auto_increment,
subject_name varchar(50)
);

create table marks(
marks_id int primary key auto_increment,
student_id int,
subject_id int,
marks int,
foreign key(student_id) references students(student_id),
foreign key(subject_id) references subjects(subject_id)
);

DELIMITER $$
create procedure addstudents(
student_name varchar(50),
student_gender enum("M","F"),
student_contact varchar(50),
student_email varchar(50)
)
begin
	insert into students(student_name,student_gender,student_contact,student_email)
    values(student_name,student_gender,student_contact,student_email);
end $$
DELIMITER ;


call addstudents("lavanya","F","919652973128","lavanya@gmail.com");


select * from students;


insert into subjects(subject_name)
values("hindi"),("Math"),("English");


insert into marks(student_id,subject_id,marks)
values (1,1,59),(1,2,69),(1,3,55);

insert into marks(student_id,subject_id,marks)
values (2,1,75),(2,2,59),(2,3,88);

insert into marks(student_id,subject_id,marks)
values (3,1,88),(3,2,69),(3,3,67);

insert into marks(student_id,subject_id,marks)
values (4,1,77),(4,2,55),(4,3,62);


select marks_id,m.marks,s.subject_name,st.student_name from marks m
join subjects s on m.subject_id=s.subject_id 
join students st on m.student_id=st.student_id
 order by marks_id;
 
 select s.student_id,
 s.student_name,
 sum(m.marks) as sum,avg(m.marks) as avgValue
 from students s join marks m on s.student_id=m.student_id
 group by s.student_id,s.student_name order by sum desc ;
 
 
select count(s.student_id) as strength
from students s ;

SELECT 
    st.student_name,
    MAX(CASE WHEN su.subject_name = 'Hindi' THEN m.marks END) AS Hindi,
    MAX(CASE WHEN su.subject_name = 'Math' THEN m.marks END) AS Math,
    MAX(CASE WHEN su.subject_name = 'English' THEN m.marks END) AS English
FROM marks m
JOIN students st ON m.student_id = st.student_id
JOIN subjects su ON m.subject_id = su.subject_id
GROUP BY st.student_id, st.student_name;
