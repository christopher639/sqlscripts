CREATE PROCEDURE Deposit
    @account_number VARCHAR(25),
    @amount DECIMAL(10,2)
AS
BEGIN
    BEGIN TRANSACTION;

    UPDATE Accounts
    SET balance = balance + @amount
    WHERE account_number = @account_number;

    INSERT INTO Transactions (type, amount, phone, national_id)
    SELECT 'deposit', @amount, c.phone, a.national_id
    FROM Accounts a
    JOIN Customers c ON a.national_id = c.national_id
    WHERE a.account_number = @account_number;

    COMMIT;
END;