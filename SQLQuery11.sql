CREATE PROCEDURE OpenAccount
    @account_name VARCHAR(25),
    @account_type VARCHAR(25),
    @national_id VARCHAR(25),
    @account_number VARCHAR(25)
AS
BEGIN
    INSERT INTO Accounts (account_number, account_name, account_type, national_id)
    VALUES (@account_number, @account_name, @account_type, @national_id);

    INSERT INTO Transactions (type, national_id, amount, phone,created_at)
    VALUES ('account_open', @national_id, 0, getdate(),NULL);
END;