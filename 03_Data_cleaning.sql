

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country,
    SourceSheet
INTO RetailCleaned
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Invoice,
                StockCode,
                Description,
                Quantity,
                InvoiceDate,
                Price,
                Customer_ID,
                Country,
                SourceSheet
            ORDER BY (SELECT NULL)
        ) AS RowNum
    FROM RetailCombined
) AS T
WHERE RowNum = 1;

SELECT * FROM RetailCleaned