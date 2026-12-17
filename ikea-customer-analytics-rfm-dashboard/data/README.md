# Data

## Source
**Online Retail II** dataset — UCI Machine Learning Repository (donated by Daqing Chen).
Real transaction data of a UK-based, non-store online gift-ware retailer, **01-Dec-2009 to 09-Dec-2011**.

| Item | Value |
|------|-------|
| Raw rows | 1,067,371 (page 1: 541,910 + page 2: 525,461) |
| Raw columns | Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer ID, Country |

## Folder contents
```
data/
└── raw/
    ├── online_retail_II_page_1.csv.gz   # backup copy of raw data (gzip)
    └── online_retail_II_page_2.csv.gz
```
The raw files are stored gzip-compressed to keep the repo small. Unzip with `gunzip -k <file>` or read directly with pandas (`pd.read_csv("file.csv.gz")`).

## Cleaned dataset (not in repo)
`Online_Retail_Clean_Combined.xlsx` (sheet `Clean_Data`, 776,579 rows × 19 columns) is the table loaded into Power BI. It is ~57 MB, so it is excluded by `.gitignore`. It is already embedded inside `dashboard/ikea_customer_analytics.pbix`. To rebuild it, follow `docs/rfm_methodology.md` and run the scripts in `sql/`.

See `docs/data_dictionary.md` for column definitions.
