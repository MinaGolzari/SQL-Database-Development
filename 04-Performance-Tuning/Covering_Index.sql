-- Covering Index on Sales.Invoices
-- Demonstrates a narrow index vs. a covering index (INCLUDE columns)
-- Database: WideWorldImporters


-- Option A: Index on join/filter column only (may still require lookups for other columns)
CREATE NONCLUSTERED INDEX IX_Invoices_CustomerID
ON Sales.Invoices (CustomerID);

-- Option B: Covering index — includes frequently selected columns in the leaf level
-- DROP INDEX IX_Invoices_CustomerID_Covering ON Sales.Invoices;  -- uncomment to recreate
CREATE NONCLUSTERED INDEX IX_Invoices_CustomerID_Covering
ON Sales.Invoices (CustomerID)
INCLUDE
(
    InvoiceDate,
    BillToCustomerID
);
