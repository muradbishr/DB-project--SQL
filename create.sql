CREATE DATABASE project;

----------------


CREATE TABLE student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    email VARCHAR(50),
    date_of_birth DATE,
    gender VARCHAR(10),
    advisor_id INT  
    FOREIGN KEY (advisor_id) REFERENCES employees(employee_id),
    department_id INT  
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


------------------



CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    student_count INT,
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);


------------------




CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    email VARCHAR(50),
    date_of_birth DATE,
    hire_date DATE,
    job_type VARCHAR(50),
    gender VARCHAR(10),
    salary DECIMAL(4,2),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


------------------




CREATE TABLE stocks (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


------------------



CREATE TABLE courses (
    cours_ID INT,
    cours_type VARCHAR(255),
    cours_level INT ,
    start_date date,
    end_date date,
    instructor_id INT,
    department_id INT,
    average_grade DECIMAL(4,2),
    CONSTRAINT pk_courses PRIMARY KEY (cours_ID),
    CONSTRAINT fk_depart3e FOREIGN KEY (department_id) REFERENCES departments(department_id)
);


------------------



CREATE TABLE student_course (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(cours_id)
);




----------------



CREATE TABLE grades (
    id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2),
    CONSTRAINT FK_student FOREIGN KEY (student_id) REFERENCES student(student_id),
    CONSTRAINT FK_course FOREIGN KEY (course_id) REFERENCES courses(cours_id)
);



-----------------




CREATE TABLE events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(50),
    event_date DATE,
    location VARCHAR(50)
);