-------rules---------

CREATE RULE PhoneNumberFormatRule
AS
    @phoneNumber LIKE '([0-9][0-9][0-9]) [0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]';


GO


 CREATE RULE EmailValidationRule
AS
    @email LIKE '%@%.%';


GO


 CREATE RULE QuantityAvailabilityRule
AS
    @quantity >= 0;


GO

-------------------


EXEC sp_bindrule     'PhoneNumberFormatRule' , 'student.phone_number';



EXEC sp_bindrule     'EmailValidationRule' , 'student.email';



EXEC sp_bindrule     'QuantityAvailabilityRule' , 'stock.quantity';