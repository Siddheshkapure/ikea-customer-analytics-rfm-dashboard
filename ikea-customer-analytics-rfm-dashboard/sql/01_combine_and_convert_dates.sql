SELECT * FROM dbo.[year2010-2011];


-- CHECK ROW COUNTS AFTER IMPORT 

SELECT COUNT(*) AS Roms_2069_2010 FROM dbo.[Year 2009-2010];
SELECT COUNT(*) AS Rows_2010_2011 FROM dbo.[Year2010-2011];

DROP TABLE IF EXISTS dbo.RetailCombined;

SELECT 
    Invoice, StockCode, Description, Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120), -- yyyy-mm-dd
        TRY_CONVERT(datetime2, InvoiceDate, 105), -- dd-mm-yyyy
        TRY_CONVERT(datetime2, InvoiceDate, 101), -- mm/dd/yyyy
        TRY_CONVERT(datetime2, InvoiceDate, 103)  -- dd/mm/yyyy
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country, '2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[Year 2009-2010]

UNION ALL

SELECT 
    Invoice, StockCode, Description, Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105),
        TRY_CONVERT(datetime2, InvoiceDate, 101),
        TRY_CONVERT(datetime2, InvoiceDate, 103)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country, '2010-2011' AS SourceSheet
FROM dbo.[Year 2010-2011];


-- CONFIRM THE CONVERSION WORKED CLEANLY
SELECT COUNT(*) AS Total_Rows FROM dbo.RetailCombined;
SELECT COUNT(*) AS Failed_Dates FROM dbo.RetailCombined WHERE InvoiceDate IS NULL;
SELECT COUNT(*) AS Failed_Prices FROM dbo.RetailCombined WHERE Price IS NULL;
 


