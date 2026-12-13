
/* 
 In this file We combined both tables because we want to analyse the complete retail sales
 data across both years instead of analysing each year separately.

 use UNION ALL to bring all records in one table 

Q. Why did you use UNION ALL instead of JOIN?

Because  we wanted to stack rows from two tables with the same structure. 
JOIN is used to combine related columns from different tables based on a matching condition.
*/

SELECT 
Invoice , 
StockCode,
Description,
Quantity,
COALESCE(
TRY_CONVERT(DATETIME2, InvoiceDate , 120),
TRY_CONVERT(DATETIME2, InvoiceDate , 105)
) AS InvoiceDate,
TRY_CONVERT(decimal(10,2) , Price) AS Price,
Customer_ID,
Country,
'2009-2010' AS SourceSheet
INTO dbo.RetailCombined -- creating a new table and storing combined data into it
FROM [Year 2009-2010]

UNION ALL

SELECT 
Invoice , 
StockCode,
Description,
Quantity,
COALESCE(
TRY_CONVERT(DATETIME2, InvoiceDate , 120),
TRY_CONVERT(DATETIME2, InvoiceDate , 105)
) AS InvoiceDate,
TRY_CONVERT(decimal(10,2) , Price) AS Price,
Customer_ID,
Country,
'2010-2011' AS SourceSheet
FROM [year 2010-2011]

select * from RetailCombined