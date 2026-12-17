# SQL scripts (SQL Server)

Run in order:

| File | Purpose |
|------|---------|
| `01_combine_and_convert_dates.sql` | Row-count check after import, then `UNION ALL` the 2009-10 and 2010-11 tables into `dbo.RetailCombined` with robust date parsing (`TRY_CONVERT`, several formats) and `decimal(10,2)` price. Ends with checks for failed date/price conversions. |
| `02_data_quality_checks.sql` | Counts missing Customer ID, quantity ≤ 0, missing description, and lists exact duplicate rows. |
| `03_deduplicate_final_table.sql` | Removes exact duplicates with `ROW_NUMBER()` and writes `dbo.RetailCleaned`. |
| `04_preview_cleaned_table.sql` | `SELECT *` preview of the cleaned table. |

## Notes
- Scripts 01–03 combine, type-convert and de-duplicate. The remaining business filters (missing Customer ID, cancelled invoices, price ≤ 0, non-product codes) and the RFM scoring are recorded in the cleaning log — see `docs/rfm_methodology.md`.
- Scripts are kept exactly as written. Small clean-ups worth making before reuse:
  - `01`: the first two statements reference `dbo.[year2010-2011]` / `dbo.[Year2010-2011]` (no space) while the `UNION` uses `dbo.[Year 2010-2011]` — use one consistent table name.
  - `01`: alias `Roms_2069_2010` looks like a typo for `Rows_2009_2010`.
