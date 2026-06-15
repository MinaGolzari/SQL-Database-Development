-- INTERSECT — Names present in both Customers and Invoices
-- Shows customers whose name also appears as a bill-to on an invoice
-- Database: WideWorldImporters


SELECT CustomerName
FROM Sales.Customers

INTERSECT

SELECT BillToCustomerName
FROM Sales.Invoices
WHERE BillToCustomerName IS NOT NULL

ORDER BY CustomerName;
