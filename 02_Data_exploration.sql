/*
   In this file we will perform data exploration of our data and extract 
   insites 
*/

-- 1. Checking Missing customerID
SELECT 
COUNT(*) AS Missing_CustomerID
FROM RetailCombined
WHERE Customer_ID IS NULL;

-- 2. checking negative or zero quantities
SELECT
COUNT(*) AS Negative_Qty
FROM RetailCombined
WHERE Quantity <= 0;

-- 3. Checking missing description
SELECT
COUNT(*) AS Missing_Desc
FROM RetailCombined
WHERE Description IS NULL

-- 4. Checking duplicate rows
SELECT Invoice , StockCode , Description , Quantity , InvoiceDate , Price ,Customer_ID , Country,
COUNT(*) AS DuplicateCount 
FROM RetailCombined
GROUP BY Invoice , StockCode , Description , Quantity , InvoiceDate , Price ,Customer_ID , Country
HAVING COUNT(*) > 1;




