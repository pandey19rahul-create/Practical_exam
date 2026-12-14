---- Insert new student
INSERT INTO Students (student_id, name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES (5001, 'Rohan Sharma', '2004-04-15', 'M', 'rohan.new@student.edu', '9123459999', 'Surat, Gujarat', '2026-07-15', 1);

-- Insert new faculty member
INSERT INTO Faculty (faculty_id, name, email, phone_number, department_id)
VALUES (161, 'Dr. Vikram Mehta', 'vikram.new@college.edu', '9876549999', 1);

-- Insert new course
INSERT INTO Courses (course_id, course_name, faculty_id)
VALUES (261, 'Advanced SQL', 161);

-- Insert new enrollment
INSERT INTO Enrollment (enrollment_id, student_id, course_id, enrollment_date)
VALUES (6501, 5001, 261, '2026-07-16');

-- Update students phone number
UPDATE Students
SET email = 'rohan.updated@student.edu',
    phone_number = '9898989898',
    address = 'Ahmedabad, Gujarat'
WHERE student_id = 5001;

-- delete records of drop students
DELETE FROM Enrollment WHERE student_id = 5001;
DELETE FROM Attendance WHERE student_id = 5001;
DELETE FROM Grades WHERE student_id = 5001;

DELETE FROM Students
WHERE student_id = 5001;



--  Computer Science Department students
SELECT s.student_id, s.name, s.email, d.department_name
FROM Students s
JOIN Departments d
    ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

--  Query 5

SELECT 
    s.student_id,
    s.name,
    SUM(g.marks_obtained) AS total_marks,
    ROUND(AVG(g.marks_obtained), 2) AS avg_marks
FROM Students s
JOIN Grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY total_marks DESC
LIMIT 10;

--  Query 6

SELECT 
    s.student_id,
    s.name,
    COUNT(a.attendence_id) AS total_classes,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_classes,
    ROUND((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / COUNT(a.attendence_id), 2) AS attendance_percentage
FROM Students s
JOIN Attendance a
    ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / COUNT(a.attendence_id) < 75;

--  Query 7




SELECT 
    s.student_id,
    s.name,
    ROUND((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / COUNT(a.attendence_id), 2) AS attendance_percentage,
    MIN(g.marks_obtained) AS lowest_marks
FROM Students s
JOIN Attendance a
    ON s.student_id = a.student_id
JOIN Grades g
    ON s.student_id = g.student_id
WHERE g.grade = 'F' OR g.marks_obtained < 40
GROUP BY s.student_id, s.name
HAVING (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / COUNT(a.attendence_id) < 50;




-- query 8
select * from Grades;
select * from Attendance;
SELECT 
    s.student_id,
    s.name,
    g.marks_obtained,
    ROUND(SUM(CASE
                WHEN a.status = 'Present' THEN 1
                ELSE 0
            END) * 100 / COUNT(a.attendence_id)) as perfect_percentage
FROM
    Grades g
        JOIN
    Students s ON g.student_id = s.student_id
        JOIN
    Attendance a ON a.student_id = s.student_id
where 
	marks_obtained > 90
    or g.grade="A+"
GROUP BY s.student_id , s.name,g.marks_obtained
HAVING 
ROUND(SUM(CASE
                WHEN a.status = 'Present' THEN 1
                ELSE 0
            END) * 100 / COUNT(a.attendence_id))=100 ;
            
            
            
            
            
-- query 9            
            
            
select * from faculty;
select * from Courses;            
select f.name,c.course_id,c.course_name
from Faculty f 
left join
Courses c
on f.faculty_id =c.faculty_id
where c.course_name is null  ;            

-- query 10









select name from students order by name asc;


select 
	d.department_name,count(s.student_id)   Total_students_enrolled
from 
	Students s
join 
	Departments d
group by d.department_name ;    

select * from Grades;

-- Query 11
select 
	c.course_name,
    avg(g.marks_obtained) as average_marks
from     
    Courses c
join
	Grades g
on
	c.course_id=g.course_id
group by  
	c.course_name;



-- Query 12



select 
	s.student_id,
	s.name , 
    round(sum(case when a.status="Present"then 1 else 0 end)/count(a.attendence_id)) as "average_attendace_%"
from 
	students s 
join 
	Attendance a    
on 
	s.student_id=a.student_id
group by 
	s.student_id,
	s.name
;




-- Query 13


select 
	c.course_name,
    max(g.marks_obtained) as highest_marks,
    min(g.marks_obtained) as lowest_marks 
from 
	Courses c 
join 
	Grades g
group by 
	c.course_name;    
 
 -- Query 14
select 
	d.department_name ,
	count(s.student_id) total_students
from 
	Departments d
join 
	Students s
group by
	d.department_name;
    
-- Query 15 


select 
	s.student_id, 
	s.name, 
    s.dob, 
    s.gender, 
    s.email, 
    s.phone_number, 
    s.address, 
    s.admission_date, 
    s.department_id, 
    d.department_name 
from 
	Students s
join 
	Departments d;    
select * from Students;    
select * from Courses;    
select * from Faculty;    
select
	s.name ,
    c.course_id,
    c.course_name 
from 
	Students s
left join
	Grades g
on
   s.student_id=g.student_id
left join 
	Courses c
on 
	c.course_id=g.course_id
where 
	c.course_id is null;
    
-- Query 16

select  
	c.course_name,
	f.name 
from 
	Courses c
right join 
	Faculty f
on 
	c.faculty_id=c.faculty_id	
where c.faculty_id is null;    

-- Query 17



select 
	s.name,
    g.grade
from  
	Students s
left join 
	Grades g
on 
	s.student_id=g.student_id
union

select 
	s.name,
    g.grade
from  
	Students s
right join 
	Grades g
on 
	s.student_id=g.student_id
where 
	g.grade is null;
    
    
-- Query 18    
    
    
    
    
SELECT 
    s.name
FROM
    Students s
        JOIN
    Grades g ON g.student_id = s.student_id
WHERE
    g.marks_obtained > (SELECT 
            AVG(marks_obtained)
        FROM
            Grades);
            
            
            
-- Query 19            
            
            
select 
	count(*)
from
	(select 
		student_id
	from
		Attendance
	where 
		status="Absent"
    group by 
		student_id
    having 
		count(attendence_id)>10)
     as t;
    
-- Query 20    
    
    
    
select 
	month(attendence_date)
from 
Attendance;

-- Query 21






SELECT 
    TIMESTAMPDIFF(YEAR,
        admission_date,
        CURDATE())
FROM
    Students;

-- Query 22

SELECT 
    DATE_FORMAT(attendence_date,"%d-%m-%y")
FROM
    Attendance;
    
-- Query 23

select 
	upper(name)	 
from
	Faculty;


-- Query 24    


select 
	trim(name) 
from 
	Students;

-- Query 25

    
select 
	student_id,
    name,
    coalesce(nullif(trim(email),""),"email; not provided") as email
from 
	Students;	
    
-- Query 26    
select *,rank()over(order by marks_obtained desc) as `rank`
from 
	Grades;
-- Query 27    
select * from attendance;
select * from Courses;    
select 
	s.student_id,	
	a.student_id,
    a.attendence_id,
    a.course_id,
    c.course_name,
    a.attendence_date,
    a.status,
    count(a.attendence_id) 
		over(partition by  
				a.student_id,
                a.course_id
             order by 
				a.attendence_date,
                a.attendence_id)  as cumulative_classes,
	sum(case 
			when status="Present" then 1 else 0 end) 
		over(partition by 
				a.student_id,
				a.course_id 
			 order by 
				a.attendence_id, 
                a.attendence_date) as cumulative_present,
	round((
    sum(case when status="Present" then 1 else 0 end) 
         over(partition by 
			 	a.student_id,
			 	a.course_id 
			 order by 
				a.attendence_id, 
                a.attendence_date)*100)/
		 count(a.attendence_id) 
		     over(partition by  
				a.student_id,
                a.course_id
                  order by 
				a.attendence_date,
                a.attendence_id)                 
           ,2
		) as comulative_attendance_per
                
			
from 
	Attendance a
join
	Students s
on	
	a.student_id=s.student_id
join 
    Courses c
on 
	c.course_id=a.course_id
ORDER BY 
	a.student_id,
    a.course_id,
    a.attendence_date,
    a.attendence_id;    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    -- select the running total of students enrolled per month
select * from Enrollment;    
SELECT 
    DATE_FORMAT(enrollment_date, '%Y-%m') AS enrollment_month,
    COUNT(enrollment_id) AS students_enrolled,
    SUM(COUNT(enrollment_id)) OVER (
        ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')
    ) AS running_total_students
FROM Enrollment
GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m')
ORDER BY enrollment_month;


-- satudents Performance level
select s.name,g.marks_obtained,g.grade 
,
case
when marks_obtained>=90 then "Excellent" 
when marks_obtained between 70 and 90 then "Excellent" 
else "Need Improvment"
end   AS performance_level
from 
	Grades g
join
	Students s 
on 
	g.student_id=s.student_id;
    
    
    
-- categorise  attendance records
select  s.name,case 
when round((
    sum(case when status="Present" then 1 else 0 end) 
         *100)/
		 count(a.attendence_id) 
		     ,2 
)>80  then  "Regular"
when round((
    sum(case when status="Present" then 1 else 0 end) 
         *100)/
		 count(a.attendence_id) 
		     ,2 
) between 50 and 80 then "Irregular"
else "Defaulter"
end  as attendance_record
from Students s
join 
	Attendance a
on 
	s.student_id=attendence_id
group by a.attendence_id    ;
