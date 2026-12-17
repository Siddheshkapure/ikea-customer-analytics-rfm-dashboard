# RFM Methodology & Data Cleaning

## 1. Pipeline
```
Raw CSVs (2 pages, 1,067,371 rows)
   │  sql/01  combine both years, parse dates (day-first), cast price
   ▼
SQL Server: dbo.RetailCombined
   │  sql/02  data-quality checks (missing ID, qty <= 0, missing description, duplicates)
   │  sql/03  de-duplicate exact rows
   ▼
dbo.RetailCleaned
   │  business filters + RFM scoring + segmentation + churn flag
   ▼
Online_Retail_Clean_Combined.xlsx  (sheet: Clean_Data, 776,579 rows)
   │  imported
   ▼
Power BI  →  Home · Business Overview · RFM Analysis
```

## 2. Cleaning log (row reconciliation)
| Step | Rows |
|------|-----:|
| Raw rows (page 1 + page 2 combined) | 1,067,371 |
| Removed exact duplicate rows (incl. overlapping Dec-2010) | −34,335 |
| Removed rows with missing Customer ID | −235,151 |
| Removed cancelled invoices (Invoice starts with `C`) | −18,390 |
| Removed Quantity ≤ 0 | 0 |
| Removed Price ≤ 0 | −70 |
| Removed non-product codes (postage, fees, manual, adjustments) | −2,846 |
| **Final clean rows** | **776,579** |

Check: 1,067,371 − 34,335 − 235,151 − 18,390 − 70 − 2,846 = **776,579** ✔

## 3. RFM definitions
| Metric | Definition |
|--------|-----------|
| Reference date | 10-Dec-2011 (last invoice date + 1 day) |
| Recency | Days since the customer's last purchase |
| Frequency | Number of unique invoices per customer |
| Monetary | Total revenue per customer |
| R / F / M score | Quintiles 1–5 (5 = best: most recent / most frequent / highest spend) |

## 4. Segment rules
| Segment | Rule |
|---------|------|
| Champions | R ≥ 4 **and** F ≥ 4 |
| New | R ≥ 4 **and** F ≤ 2 |
| Loyal | R ≥ 3 **and** F ≥ 3 |
| Needs Attention | R = 3 **and** F ≤ 2 |
| At Risk | R ≤ 2 **and** F ≥ 3 |
| Lost | R ≤ 2 **and** F ≤ 2 |

Rules are applied in the order Champions → New → Loyal → Needs Attention → At Risk → Lost. M score is reported on the dashboard but is not used in the segment rules.

## 5. Churn definition
`IsChurned = TRUE` when **Recency > 90 days** (no purchase in the trailing 90 days before the reference date). This is a fixed, interpretable threshold, not a statistical model.

**Interpretation note:** the flag is calculated once, as at 10-Dec-2011. "Churned % by Month / Quarter / Year" therefore shows the churn rate of customers *active in that period*, not the rate at which customers churned in that period. Later periods look healthier partly because customers active close to the reference date cannot yet be 90 days inactive.
