-- EXCEPT — Customers never used as bill-to on an invoice
-- Rows in the first set that are not in the second set
-- Database: WideWorldImporters


SELECT CustomerName
FROM Sales.Customers

EXCEPT

SELECT BillToCustomerName
FROM Sales.Invoices
WHERE BillToCustomerName IS NOT NULL

ORDER BY CustomerName;
