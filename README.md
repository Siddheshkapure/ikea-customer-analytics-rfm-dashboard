# ikea-customer-analytics-rfm-dashboard
Customer analytics for IKEA Gifting: SQL data cleaning, RFM segmentation and 90-day churn analysis in an interactive Power BI dashboard.


# 🛋️ IKEA Customer Analytics & RFM Segmentation Dashboard

An end-to-end customer analytics project for **IKEA Gifting** (a UK online gift-ware retailer): SQL data cleaning → RFM segmentation & 90-day churn flag → a 3-page interactive **Power BI** dashboard.

![Home](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/images/home_page.png)

## Business problem
Marketing and CRM teams had no data-driven view of which customers drive revenue and which are drifting away, so retention spend was reactive and untargeted. This project segments customers with **RFM** and quantifies churn so effort can be focused where it pays off.

## Headline results
| Customers | Revenue | Churned % | Avg customer value |
|----------:|--------:|----------:|-------------------:|
| 5,852 | 17.07M | 50.70% | ≈ 2.92K |

- **Champions = 25% of customers but ~69% of revenue**
- **50.7%** of customers have been inactive for 90+ days
- **At Risk** (830 customers, ≈1.6M revenue) is the biggest win-back opportunity

## Dashboard
| Business Overview | RFM Analysis |
|---|---|
| ![Overview](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/images/business_overview.png) | ![RFM](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/images/rfm_analysis.png) |

## RFM segments
| Segment | Rule |
|---------|------|
| Champions | R ≥ 4 & F ≥ 4 |
| Loyal | R ≥ 3 & F ≥ 3 |
| At Risk | R ≤ 2 & F ≥ 3 |
| New | R ≥ 4 & F ≤ 2 |
| Needs Attention | R = 3 & F ≤ 2 |
| Lost | R ≤ 2 & F ≤ 2 |

Scores are quintiles (1–5, 5 = best). **Churn** = no purchase in the 90 days before 10-Dec-2011.

## Data
**Online Retail II** (UCI Machine Learning Repository) — 1,067,371 raw transactions, Dec 2009 – Dec 2011. After cleaning: **776,579 rows**. Cleaning steps are reconciled in [`docs/rfm_methodology.md`](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/docs/rfm_methodology.md).

## Tech stack
SQL Server (T-SQL) · RFM scoring · Power BI Desktop (DAX, bookmarks, custom theme)

## Repository structure
```
ikea-customer-analytics-rfm-dashboard/
├── README.md
├── .gitignore
├── dashboard/
│   ├── ikea_customer_analytics.pbix          # Power BI report (data embedded)
│   ├── ikea_customer_analytics_export.pdf    # PDF export
│   └── IKEA_Project_Theme.json               # "Scandi Blue Yellow" theme
├── sql/
│   ├── README.md
│   ├── 01_combine_and_convert_dates.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_deduplicate_final_table.sql
│   └── 04_preview_cleaned_table.sql
├── docs/
│   ├── BRD.md                                # Business Requirements Document
│   ├── data_dictionary.md
│   └── rfm_methodology.md
├── data/
│   ├── README.md
│   └── raw/                                  # gzip backup of source CSVs
├── assets/                                   # logo and page backgrounds
└── images/                                   # dashboard screenshots
```

## How to use
1. Open `dashboard/ikea_customer_analytics.pbix` in **Power BI Desktop** (data is embedded, no setup needed).
2. To apply the theme elsewhere: *View → Themes → Browse for themes →* `IKEA_Project_Theme.json`.
3. To rebuild the data: run `sql/01 → 03`, then apply the business filters and RFM scoring in `docs/rfm_methodology.md`.

## Documentation
- 📄 [Business Requirements Document](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/docs/BRD.md)
- 🗂️ [Data dictionary](https://github.com/Siddheshkapure/ikea-customer-analytics-rfm-dashboard/blob/main/ikea-customer-analytics-rfm-dashboard/docs/data_dictionary.md)

## Author
Siddhesh Kapure · [LinkedIn](#) · [Email](#)

_Dataset: Daqing Chen, Online Retail II, UCI Machine Learning Repository._
