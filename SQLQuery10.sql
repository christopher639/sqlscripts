CREATE PROCEDURE Transfer
    @from_account VARCHAR(25),
    @to_account VARCHAR(25),
    @amount DECIMAL(10,2)
AS
BEGIN
    BEGIN TRANSACTION;

    -- deduct sender
    UPDATE Accounts
    SET balance = balance - @amount
    WHERE account_number = @from_account;

    -- add receiver
    UPDATE Accounts
    SET balance = balance + @amount
    WHERE account_number = @to_account;

    -- log sender transaction
    INSERT INTO Transactions (type, amount)
    VALUES ('transfer_out', @amount);

    -- log receiver transaction
    INSERT INTO Transactions (type, amount)
    VALUES ('transfer_in', @amount);

    COMMIT;
END;