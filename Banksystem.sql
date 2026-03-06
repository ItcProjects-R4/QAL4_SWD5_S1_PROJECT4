CREATE DATABASE Banksystem;
use Banksystem
create table Accounts(
account_id int primary key identity, 
account_num int unique not null,
balance decimal(10,2) not null,
account_type Varchar(10) not null
);
ALTER TABLE Accounts
ADD overdraft_limit decimal(10,2) DEFAULT 0;
CREATE NONCLUSTERED INDEX idx_AccountNumber
ON Accounts(account_num);
alter table Accounts 
add constraint CK_Balance
check (balance >= 0);
alter table Accounts
add constraint CK_account_type
check (account_type in ('Savings','Current'));
create table Transactions
(
Trans_id int primary key identity,
Trans_type nvarchar(100) not null check(Trans_type in ('deposit','withdraw')),
Trans_date Datetime not null default getdate(),
account_id int  foreign key references Accounts(Account_id)
);
select * from Accounts;
GO
CREATE TRIGGER trg_PreventNegativeBalance
ON Accounts
AFTER UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE Balance < 0
    )
    BEGIN
        RAISERROR (' Balance cannot be negative',16,1);
        ROLLBACK TRANSACTION;
    END
END;
SELECT name
FROM sys.triggers;
ALTER TABLE Accounts
ADD name NVARCHAR(100);
select *from Accounts;