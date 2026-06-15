# WideWorldImporters schema notes

Reference for the sample database. Run `Database_Overview.sql`, `Table_Row_Counts.sql`, and `Relationship_Analysis.sql` for live metadata.

**Database:** WideWorldImporters (Microsoft Sample DB)  
**Last Updated:** 2026-06-04  
**Type:** OLTP (Online Transaction Processing)

---

## Overview

WideWorldImporters is a wholesale company selling unusual items (novelties, spices, food). The database tracks:
- Sales orders and invoices
- Customer management
- Supplier purchasing
- Warehouse inventory
- System-versioned tables (temporal/history tracking)

**Total Tables:** ~40+ (see below)

---

## Schema Organization

The database is organized into 5 main schemas:

| Schema | Purpose | Key Tables |
|--------|---------|-------------|
| **Application** | System configuration & reference data | People, Cities, Countries |
| **Sales** | Customer orders & transactions | Orders, Invoices, Customers |
| **Purchasing** | Supplier management & purchase orders | Suppliers, PurchaseOrders |
| **Warehouse** | Inventory management | StockItems, StockHoldings |
| **Dropped Ledger** | Archived/deleted ledger tables | (Historical only) |

---

## Tables by Schema

### Application Schema (System Reference)
- `Application.Cities` (System-Versioned)
- `Application.Countries` (System-Versioned)
- `Application.DeliveryMethods` (System-Versioned)
- `Application.PaymentMethods` (System-Versioned)
- `Application.People` (System-Versioned)
- `Application.StateProvinces` (System-Versioned)
- `Application.SystemParameters`
- `Application.TransactionTypes` (System-Versioned)

### Sales Schema (Customer & Orders)
- `Sales.BuyingGroups` (System-Versioned)
- `Sales.CustomerCategories` (System-Versioned)
- `Sales.Customers` (System-Versioned)
- `Sales.CustomerTransactions`
- `Sales.InvoiceLines`
- `Sales.Invoices`
- `Sales.OrderLines`
- `Sales.Orders`
- `Sales.SpecialDeals`

### Purchasing Schema (Suppliers & Procurement)
- `Purchasing.PurchaseOrderLines`
- `Purchasing.PurchaseOrders`
- `Purchasing.SupplierCategories` (System-Versioned)
- `Purchasing.Suppliers` (System-Versioned)
- `Purchasing.SupplierTransactions`

### Warehouse Schema (Inventory Management)
- `Warehouse.ColdRoomTemperatures` (System-Versioned)
- `Warehouse.Colors` (System-Versioned)
- `Warehouse.PackageTypes` (System-Versioned)
- `Warehouse.StockGroups` (System-Versioned)
- `Warehouse.StockItemHoldings`
- `Warehouse.StockItems` (System-Versioned)
- `Warehouse.StockItemStockGroups`
- `Warehouse.StockItemTransactions`
- `Warehouse.VehicleTemperatures`

### Dropped Ledger Tables
- Archived ledger tables (historical only)

---

## Key Business Tables (Priority for Queries)

| Priority | Table | Purpose | Row Count (approx) |
|----------|-------|---------|-------------------|
| ⭐⭐⭐ | `Sales.Orders` | Customer orders | Largest table |
| ⭐⭐⭐ | `Sales.OrderLines` | Line items per order | Very large |
| ⭐⭐ | `Sales.Invoices` | Billing records | Large |
| ⭐⭐ | `Warehouse.StockItems` | Product catalog | Medium |
| ⭐⭐ | `Sales.Customers` | Customer master | Small-Medium |
| ⭐ | `Purchasing.PurchaseOrders` | Supplier orders | Medium |
| ⭐ | `Application.People` | Users/employees | Small |

---

## System-Versioned Tables (Temporal Tables)

**What does "System-Versioned" mean?**  
These tables automatically track history. You can query data "as of" any point in time.

**All system-versioned tables:**
- `Application.Cities`, `Countries`, `People`, `StateProvinces`
- `Purchasing.Suppliers`, `SupplierCategories`
- `Sales.BuyingGroups`, `CustomerCategories`, `Customers`
- `Warehouse.ColdRoomTemperatures`, `Colors`, `PackageTypes`, `StockGroups`, `StockItems`

**Query example for temporal data:**
```sql
-- See how StockItems looked on Jan 1, 2020
SELECT * 
FROM Warehouse.StockItems 
FOR SYSTEM_TIME AS OF '2020-01-01';