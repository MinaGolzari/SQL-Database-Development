# Business questions → scripts

All scripts use **WideWorldImporters**.

## Sales & customers

| Question | Script |
|----------|--------|
| Revenue by year / month? | `02-Business-Analysis/Revenue_By_Year.sql`, `Revenue_By_Month.sql` |
| Revenue by customer / product? | `06-Views/vw_CustomerRevenue.sql`, `vw_ProductPerformance.sql` |
| Top 10 customers or products? | `02-Business-Analysis/Top_Customers.sql`, `Top_Products.sql` |
| Year-over-year growth %? | `Revenue_Previous_Year_Growth.sql` |
| Customer lifetime value? | `10-Dashboard-Reporting/Customer_Lifetime_Value(CLV).sql` |
| Customer tiers (detail / summary)? | `03-Advanced-Analytics/Customer_Segmentation.sql`, `10-Dashboard-Reporting/Customer_Segmentation.sql` |

## Advanced analytics

| Question | Script |
|----------|--------|
| Monthly growth %? | `10-Dashboard-Reporting/Monthly_Growth.sql` |
| Running total revenue? | `03-Advanced-Analytics/CTE/Running_Total_Revenue.sql` |
| Best product per category? | `Top_Product_Per_Category.sql` |
| `LAG` / `LEAD` / `RANK`? | `03-Advanced-Analytics/Window_Functions/` |
| `UNION` / `INTERSECT` / `EXCEPT`? | `03-Advanced-Analytics/Set_Operations/` |

## Dashboard & objects

| Question | Script |
|----------|--------|
| One-row KPIs? | `10-Dashboard-Reporting/Executive_KPI.sql` |
| Multi-result dashboard proc? | `05-Stored-Procedures/usp_RevenueDashboard.sql` |
| Views / functions / other procs? | `06-Views/`, `07-Functions/`, `05-Stored-Procedures/` |

## Performance & admin

| Question | Script |
|----------|--------|
| Missing indexes? | `04-Performance-Tuning/Missing_Indexes.sql` |
| Index list with columns & size? | `11-Database-Administration/Index_Inventory.sql` |
| Plan and I/O tuning? | `Query_Execution_Plan.sql`, `Statistics_IO_Examples.sql` |
| Fragmentation? | `11-Database-Administration/Fragmentation_Check.sql` |
| Schema / row counts / FKs? | `01-Schema-Analysis/` |
