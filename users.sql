-------users----------

-- Create a login for each user


CREATE LOGIN Murad WITH PASSWORD = '123abc';
CREATE LOGIN Abdullah WITH PASSWORD = '123abc';
CREATE LOGIN Ahmed WITH PASSWORD = '123abc';
CREATE LOGIN Rashad WITH PASSWORD = '123abc';





 -- Create a user for each login

USE [project];
CREATE USER Murad FOR LOGIN Murad;
CREATE USER Abdullah FOR LOGIN Abdullah;
CREATE USER Ahmed FOR LOGIN Ahmed;
CREATE USER Rashad FOR LOGIN Rashad;




 -- Grant privileges to the first user


USE [project];
GRANT SELECT, INSERT, UPDATE, DELETE ON DATABASE::[student] TO Murad;



 -- Grant privileges to the second user

USE [project];
GRANT EXECUTE, SELECT, INSERT, UPDATE, DELETE ON DATABASE::[employees] TO
Abdullah;


 -- Grant privileges to the third user


 GRANT EXECUTE ON SearchStudentsByName TO Ahmed;


 -- Grant privileges to the fourth user


 GRANT ALL PRIVILEGES ON departments TO Rashad;