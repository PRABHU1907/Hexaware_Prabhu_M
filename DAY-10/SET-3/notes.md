# Set 3 – Hospital Bed Capacity Control

## Trigger behaviour
- `BEFORE INSERT` checks the selected ward's capacity and current occupied-bed count. If the ward is full, it raises SQLSTATE `45000` with a clear message.
- `AFTER INSERT` increases the occupied-bed count for an admitted patient and records the insertion.
- `AFTER UPDATE` adjusts occupancy when a patient is discharged, readmitted, or moved to another ward, and records the change.
- `AFTER DELETE` decreases occupancy for an admitted patient and records the deletion.

The sample uses `wards.occupied_beds` as a maintained counter. The admissions and audit tables use InnoDB.

## Multi-row INSERT test
The test attempts to insert four admissions into a ward with capacity three. The trigger runs once for each row. When the ward reaches capacity, a later row raises an error. With InnoDB, the entire multi-row INSERT statement is rolled back, including earlier rows and their trigger side effects. The ward's occupied count therefore returns to its value before the statement.

## When CHECK is better
Use a CHECK constraint for a simple condition based only on columns in the same row, such as `capacity >= 0` or `occupied_beds <= capacity`. A CHECK constraint cannot conveniently compare an aggregate count of rows in another table.

## When a stored procedure is better
Use a stored procedure when admission requires a multi-step workflow, such as locking a ward row, checking capacity, inserting an admission, and returning a controlled result. It is also useful when the application should call one explicit database operation.

## JDBC application-layer testing
1. Create a JDBC connection to the MySQL database.
2. Prepare an INSERT statement for the `admissions` table.
3. Execute an insert while the ward has available capacity; verify that it succeeds.
4. Fill the ward, then attempt another admission.
5. Catch `SQLException` and inspect `getSQLState()` (expected `45000`) and `getMessage()`.
6. Query `wards`, `admissions`, and `admission_audit` to verify that the rejected admission was not stored.
7. For a batch insert, test the exception and verify the InnoDB rollback behaviour.

## Production consideration
The sample demonstrates the assignment's trigger concepts. In a concurrent hospital system, two simultaneous admissions could both read the same occupancy value unless the operation also uses suitable row locking/transaction design. A stored procedure that locks the ward row with `SELECT ... FOR UPDATE` is a stronger design for concurrency control.
