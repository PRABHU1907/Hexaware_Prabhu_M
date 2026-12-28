# Set 2 – Bank Account Balance Guard

## Trigger behaviour
- `BEFORE UPDATE` on `accounts` rejects a negative balance when the account type is `SAVINGS`.
- `AFTER INSERT`, `AFTER UPDATE`, and `AFTER DELETE` on `account_transaction` write audit rows.
- Those transaction triggers also recalculate `accounts.last_txn_date` from the latest remaining transaction for the relevant account.

## Five-account batch test
The test updates five accounts in one SQL statement. One savings account is assigned a negative balance. The trigger raises SQLSTATE `45000`. Because the tables use InnoDB, the failing multi-row statement is rolled back as a whole: the other four rows from that same statement are not left updated. If the statement is inside an explicit transaction, the transaction generally remains active after a statement error; the application can correct the issue or roll back the transaction.

## Why MySQL has no INSTEAD OF trigger
MySQL supports row-level BEFORE and AFTER triggers, but not INSTEAD OF triggers. An INSTEAD OF trigger is commonly used on a view to replace the requested insert/update/delete operation with custom work. In MySQL, use a view with supported updatable-view behaviour, a stored procedure, or application logic as appropriate. Use a BEFORE trigger to validate or reject a row change, and constraints such as CHECK to enforce simple row-level rules.

## Trigger limitations
- Triggers execute automatically and can hide business logic.
- MySQL triggers are row-level; there are no statement-level triggers.
- A trigger cannot start or commit a transaction.
- A trigger cannot modify the same table that caused it to execute.
- Trigger side effects can complicate debugging and transaction handling.

## Important note
The balance guard validates changes to `accounts.balance`; it does not itself calculate balances from credits and debits. A production banking system should use carefully designed transactional balance updates and concurrency controls.
