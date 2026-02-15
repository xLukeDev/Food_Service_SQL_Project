CREATE PROCEDURE p_AddNewClient
	@clientFirstName VARCHAR(50),
	@clientLastName VARCHAR(50),
	@clientEmail VARCHAR(100)
AS
BEGIN
	IF EXISTS (SELECT 1 FROM Customers WHERE Email = @clientEmail)
	BEGIN
		PRINT 'Uzytkownik o podanym adresie email juz istnieje';
	END
	ELSE
	BEGIN
		DECLARE @NewUserID INT;
		SET @NewUserID = NEXT VALUE FOR s_GetUserID;
		INSERT INTO Customers(CustomerID,FirstName,LastName,Email,JoinDate)
		VALUES(@NewUserID, @clientFirstName, @clientLastName, @clientEmail, CAST(GETDATE() AS DATE));

		SELECT @NewUserID AS AssignedID;
	END
END;

