# Optimization case studies

Sample workflow on **WideWorldImporters** (dev database only).

## 1. Measure the query

Run `04-Performance-Tuning/Query_Execution_Plan.sql` with actual execution plan and `STATISTICS IO/TIME`.

## 2. Find index candidates

- `04-Performance-Tuning/Missing_Indexes.sql`
- `11-Database-Administration/Index_Inventory.sql` — avoid duplicates

## 3. Add a covering index (example)

`Covering_Index.sql` — index on `Sales.Invoices(CustomerID)` including `InvoiceDate`.

## 4. Compare after

Re-run the same query; check seeks vs scans and logical reads.

See `04-Performance-Tuning/Before_After_Optimization.md` and `Execution_Plan_Analysis.md`.

## 5. Maintenance

`11-Database-Administration/Fragmentation_Check.sql`
