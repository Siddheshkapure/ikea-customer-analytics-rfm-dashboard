# Data Dictionary

**Power BI table:** `Clean_Data` — 776,579 rows × 19 columns (one row per invoice line).
RFM fields are calculated **per customer** and repeated on each of that customer's rows.

| # | Column | Type | Description |
|---|--------|------|-------------|
| 1 | Invoice | Text/Number | Invoice number |
| 2 | StockCode | Text | Product code |
| 3 | Description | Text | Product description |
| 4 | Quantity | Whole number | Units on the line (all > 0 after cleaning) |
| 5 | InvoiceDate | DateTime | Invoice timestamp (parsed day-first) |
| 6 | Price | Decimal | Unit price (£; all > 0 after cleaning) |
| 7 | Customer_ID | Whole number | Customer identifier (no blanks after cleaning) |
| 8 | Country | Text | Customer country |
| 9 | SourceSheet | Text | Origin file/sheet: `2009-2010` or `2010-2011` |
| 10 | InvoiceMonth | Text | Year-month of invoice, e.g. `2009-12` |
| 11 | Revenue | Decimal | `Quantity × Price` for the line |
| 12 | Recency | Whole number | Days between the customer's last purchase and the reference date (10-Dec-2011) |
| 13 | Frequency | Whole number | Number of unique invoices for the customer |
| 14 | Monetary | Decimal | Total revenue of the customer |
| 15 | R_Score | 1–5 | Recency quintile (5 = most recent) |
| 16 | F_Score | 1–5 | Frequency quintile (5 = most frequent) |
| 17 | M_Score | 1–5 | Monetary quintile (5 = highest spend) |
| 18 | Segment | Text | Champions / Loyal / At Risk / New / Needs Attention / Lost |
| 19 | IsChurned | Boolean | `TRUE` if Recency > 90 days |

## Calendar fields used in the report
`Year`, `Quarter`, `Month` are used as date hierarchy fields from `InvoiceDate` (Power BI auto date hierarchy).

## Report measures (names as used in the visuals)
| Measure | Meaning |
|---------|---------|
| Total Customers | Distinct customers in the current filter context |
| Total Revenue | Sum of Revenue |
| Churned % | Churned customers ÷ total customers |
| Avg Customer Value | Total Revenue ÷ Total Customers |

See `docs/rfm_methodology.md` for the calculation logic.
