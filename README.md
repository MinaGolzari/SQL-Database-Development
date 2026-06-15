# SQL Server Portfolio

Practical T-SQL samples on **[WideWorldImporters](https://github.com/Microsoft/sql-server-samples)** — schema exploration, sales analytics, performance tuning, and database objects you can run in SSMS.

## What this shows
# SQL Server Portfolio – WideWorldImporters

A comprehensive, production-style **T-SQL** project built on Microsoft's **WideWorldImporters** sample database. This repository showcases real-world database development, analytics, performance tuning, and administration skills.

## Project layout

| Area                          | Key Topics Covered |
|------------------------------|--------------------|
| **Schema Analysis**          | Table relationships, constraints, row counts, documentation |
| **Business Analysis**        | Revenue trends, top customers/products, YoY growth, segmentation |
| **Advanced Analytics**       | CTEs, Window Functions (`LAG`, `LEAD`, `RANK`, `PARTITION BY`), set operations |
| **Performance Tuning**       | Missing index detection, covering indexes, execution plans, `STATISTICS IO/TIME` |
| **Stored Procedures**        | Search, pagination, reporting, complex business logic |
| **Views**                    | Reusable business views and aggregates |
| **Functions**                | Scalar and table-valued functions (e.g., CLV, revenue calculations) |
| **Transactions & Error Handling** | `TRY/CATCH`, transaction control, rollback strategies |
| **Triggers & Auditing**      | Audit tables, DML triggers for data tracking |
| **Dashboard & Reporting**    | Executive KPIs, monthly growth, customer segmentation |
| **Database Administration**  | Index maintenance, fragmentation analysis, inventory scripts |

## Project Structure
## Setup

1. Install SQL Server 2016+ and SSMS.
2. Restore [WideWorldImporters](https://github.com/Microsoft/sql-server-samples/releases) (do **not** commit `.bak` files — see `.gitignore`).
3. Open a script and run against that database:

```sql
USE WideWorldImporters;
GO
```

## How to run

| Type | Action |
|------|--------|
| **`.sql` queries** | Open in SSMS → `USE WideWorldImporters` → Execute (F5) |
| **Views / functions / procedures** | Run the script once on a **dev** database |
| **Indexes** | `04-Performance-Tuning/Covering_Index.sql` on dev only |
| **Audit** | `09-Triggers-And-Auditing/Audit_Table.sql` then `Customer_Update_Trigger.sql` |

**Reuse views:** `SELECT * FROM Sales.vw_CustomerRevenue ORDER BY TotalRevenue DESC` instead of rewriting customer revenue joins.

## Good starting points

1. `10-Dashboard-Reporting/Executive_KPI.sql` — one-row business summary  
2. `02-Business-Analysis/Top_Customers.sql` — joins + `GROUP BY` + `TOP`  
3. `10-Dashboard-Reporting/Monthly_Growth.sql` — CTE + `LAG()` + growth %  
4. `04-Performance-Tuning/Query_Execution_Plan.sql` — plan and I/O practice  


## Technologies & Skills

**SQL Server & T-SQL**
**Stored Procedures, Views, User-Defined Functions**
**Advanced Analytics & Window Functions**
**Query Optimization & Performance Tuning**
**Transaction Management & Error Handling**
**Auditing & Triggers**
**Database Administration & Maintenance**

## Docs

- [Business_Questions.md](Documentation/Business_Questions.md)  
- [Optimization_Case_Studies.md](Documentation/Optimization_Case_Studies.md)  

---

*Sample database © Microsoft. Test object changes on a copy of the database.*
