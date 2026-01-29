--Triggers---------

CREATE TRIGGER UpdateStudentCount
ON student
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE departments
    SET student_count = (SELECT COUNT(*) FROM student WHERE department_id =
departments.department_id)
    WHERE department_id IN (SELECT department_id FROM inserted UNION SELECT department_id
FROM deleted)
END




GO


CREATE TRIGGER CheckStockQuantity
ON stocks
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE quantity < 10)
    BEGIN
        -- Raise an alert or perform a specific action
        RAISERROR ('Stock quantity is below the threshold!', 16, 1)
    END
END



GO


CREATE TRIGGER UpdateEmployeeSalary
ON employees
AFTER INSERT, UPDATE
AS
BEGIN
    UPDATE employees
    SET salary = CASE
                    WHEN job_type = 'Manager' THEN 5000
                    WHEN job_type = 'Teacher' THEN 4000
                    ELSE 3000
                END
    WHERE employee_id IN (SELECT employee_id FROM inserted)
END




GO



CREATE TRIGGER EnforceCourseCapacity
ON student_course
AFTER INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted i JOIN courses c ON c.cours_id = i.course_id WHERE
c.current_capacity >= c.max_capacity)
    BEGIN
        RAISERROR ('Course has reached maximum capacity!', 16, 1)
        ROLLBACK TRANSACTION
    END
END



GO



CREATE TRIGGER UpdateCourseAverageGrade
ON grades
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE courses
    SET average_grade = (SELECT AVG(grade) FROM grades WHERE course_id = courses.cours_id)
    WHERE cours_id IN (SELECT cours_id FROM inserted UNION SELECT course_id FROM deleted)
END




