# Before / after checklist

1. **Before** — Run your query with actual execution plan + `STATISTICS IO/TIME`. Save the `.sqlplan`.
2. **Change** — Add or adjust one index on dev (see `Covering_Index.sql`).
3. **After** — Run the **same** query again; compare reads, time, and plan operators.
4. **Decide** — Keep the index only if benefit is clear and maintenance cost is acceptable.

See `Execution_Plan_Analysis.md` for how to read common operators.
