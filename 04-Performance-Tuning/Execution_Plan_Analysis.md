# Reading execution plans

| Operator | Usually means |
|----------|----------------|
| **Index Seek** | Good — selective access |
| **Index Scan** | Reads whole index — OK on small tables, costly on large ones |
| **Key Lookup** | Extra hop to the table — consider a covering index |
| **Hash Match** | Join or aggregate on a large set |
| **Sort** | `ORDER BY` / `GROUP BY` without helpful index order |

**Warnings to check:** implicit conversions, big gap between estimated vs actual rows (update statistics).

**In SSMS:** run query with Ctrl+M (actual plan) → open plan tab → hover operators for row counts and cost %.
