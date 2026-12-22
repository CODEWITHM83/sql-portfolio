# SQL Portfolio (T-SQL / SQL Server)

Practice scripts built while learning SQL Server, organised by topic. Each folder is one skill area, ordered roughly from fundamentals to advanced.

| Folder | What's inside |
|---|---|
| `01-ddl-constraints-and-basics` | `CREATE`/`ALTER`/`INSERT`, constraints (PK, UNIQUE, CHECK, DEFAULT, FOREIGN KEY), `LIKE`, string concatenation and `CONVERT` (AdventureWorks2022 examples) |
| `02-joins` | Inner/outer joins, set operations and supporting table setup |
| `03-subqueries` | Single-row, multi-row and correlated subqueries on an employees dataset |
| `04-ctes` | Standalone CTEs, `ROW_NUMBER()` CTE patterns, recursive CTE notes |
| `05-window-functions-and-pivot` | `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `LAG`/`LEAD`, rolling windows, recursive CTE, funnel analysis, `PIVOT` with `CASE WHEN`, gaps-and-islands |
| `06-stored-procedures` | Stored procedure basics and module exercises on a sales table |

## How to run
1. Use SQL Server (SSMS or Azure Data Studio).
2. Most scripts start with `USE <database>;` (`student`, `mi`, `jdv_student`, `AdventureWorks2022`). Create the database or change the name first.
3. `05-window-functions-and-pivot/window_cte_pivot_practice_set.sql` is self-contained: it creates its own practice tables and data, then runs 10 starter queries. This is a good file to start with.

## Notes
- The practice dataset in folder 05 was generated with AI assistance for learning purposes. All data is fictional.
- Scripts are learning exercises. They are not production code.

**Author:** Mithun Mondal, Data Analyst
