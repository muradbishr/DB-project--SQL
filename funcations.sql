---funcation------

CREATE FUNCTION CalculateAge (@date_of_birth DATE)
RETURNS INT
AS
BEGIN
    DECLARE @age INT
    SET @age = DATEDIFF(YEAR, @date_of_birth, GETDATE())
    RETURN @age
END



GO


CREATE FUNCTION GetCourseDuration (@start_date DATE, @end_date DATE)
RETURNS INT
AS
BEGIN
    DECLARE @duration INT
    SET @duration = DATEDIFF(DAY, @start_date, @end_date)
    RETURN @duration
END


GO


CREATE FUNCTION GetStudentsByDepartment (@department_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT student_id, first_name, last_name, email
    FROM student
    WHERE department_id = @department_id
)



GO


CREATE FUNCTION GetEmployeeFullName (@employee_id INT)
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @full_name VARCHAR(100)
    SET @full_name = (SELECT first_name + ' ' + last_name FROM employees WHERE employee_id =
@employee_id)
    RETURN @full_name
END



GO


CREATE FUNCTION GetCourseStudentsCount (@cours_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT COUNT(*) AS student_count
    FROM student_course
    WHERE course_id = @cours_id
)




GO



CREATE FUNCTION ConvertGradeToLetter (@grade INT)
RETURNS VARCHAR(2)
AS
BEGIN
    DECLARE @letter_grade VARCHAR(2)
    SET @letter_grade = CASE
                            WHEN @grade >= 90 THEN 'A'
                            WHEN @grade >= 80 THEN 'B'
                            WHEN @grade >= 70 THEN 'C'
                            WHEN @grade >= 60 THEN 'D'
                            ELSE 'F'
                        END
    RETURN @letter_grade
END




GO




CREATE FUNCTION GetDepartmentCourses (@department_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT c.cours_id, c.cours_type, e.first_name + ' ' + e.last_name AS instructor
    FROM courses c
    JOIN employees e ON e.employee_id = c.instructor_id
    WHERE c.department_id = @department_id
)




GO



CREATE FUNCTION GetStudentGPA (@student_id INT)
RETURNS DECIMAL(4, 2)
AS
BEGIN
    DECLARE @gpa DECIMAL(4, 2)
    SET @gpa = (SELECT AVG(grade) FROM grades WHERE student_id = @student_id)
    RETURN @gpa
END
