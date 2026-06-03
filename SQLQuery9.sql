CREATE PROCEDURE Withdraw
    @account_number VARCHAR(25),
    @amount DECIMAL(10,2)
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM Accounts
        WHERE account_number = @account_number
        AND balance >= @amount
    )
    BEGIN
        UPDATE Accounts
        SET balance = balance - @amount
        WHERE account_number = @account_number;

        INSERT INTO Transactions (type, amount, phone, national_id)
        SELECT 'withdraw', @amount, c.phone, a.national_id
        FROM Accounts a
        JOIN Customers c ON a.national_id = c.national_id
        WHERE a.account_number = @account_number;
    END
    ELSE
    BEGIN
        PRINT 'Insufficient balance';
    END
END;