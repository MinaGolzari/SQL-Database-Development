-- UNION — Combine distinct customer names from two sources
-- Demonstrates UNION (removes duplicates) vs UNION ALL
-- Database: WideWorldImporters


-- Customers in master table
SELECT CustomerName AS Name, N'Customers table' AS Source
FROM Sales.Customers

UNION   -- deduplicates rows that appear in both result sets

-- Distinct bill-to names on invoices (may overlap with Customers)
SELECT DISTINCT BillToCustomerName AS Name, N'Invoice bill-to' AS Source
FROM Sales.Invoices
WHERE BillToCustomerName IS NOT NULL

ORDER BY Name;
