# Set 1 – Retail Price Change Audit

## What the triggers do
- `BEFORE UPDATE`: checks `NEW.price` against `NEW.cost`. If price is below cost, `SIGNAL SQLSTATE '45000'` rejects the update.
- `AFTER UPDATE`: uses `OLD.price` and `NEW.price` to record the previous and updated prices, the database user (`CURRENT_USER()`), and timestamp.
- Both triggers are row-level because MySQL triggers execute once for each affected row.

## Test observations
- A valid single-row update changes one product and adds one audit row.
- A valid multi-row update processes each matching product and creates one audit row per changed product.
- An invalid update is rejected. For InnoDB, a failing multi-row UPDATE statement is rolled back as a statement, including its trigger changes.

## Two risks of triggers
1. Hidden logic: a change can happen automatically when a table is modified, so developers may not notice the extra behaviour.
2. Cascading effects: one trigger can modify another table and activate additional triggers, making debugging and performance harder.

## When application code is better
Use application/service code when the rule needs complex workflows, user interaction, external API calls, or detailed error handling. Keep simple data-integrity rules close to the database.

## Listing triggers
The `information_schema.TRIGGERS` query in `test_evidence.sql` lists the triggers in the current schema.
