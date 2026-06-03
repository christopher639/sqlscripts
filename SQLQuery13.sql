alter procedure checkBalance
@account_number varchar(25)
as  
begin
	 if exists (select 1 from accounts where account_number = @account_number)
		begin
		  select account_name,balance from Accounts where account_number = @account_number;
		end

		else
			begin
			 select 'Account Not Found' as message
			end

end;

;
