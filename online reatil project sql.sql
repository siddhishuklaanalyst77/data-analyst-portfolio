use sqlpool
select*
from [dbo].[online_r]

--top customers by revenue
SELECT top 10 CustomerID,
       SUM(Quantity * UnitPrice) AS Revenue
FROM [dbo].[online_r]
GROUP BY CustomerID
ORDER BY Revenue DESC

--top products
SELECT top 10 Description,
       SUM(Quantity) AS Total_Quantity
FROM [dbo].[online_r]
GROUP BY Description
ORDER BY Total_Quantity DESC

--revenue by countries
SELECT Country,
       SUM(Quantity * UnitPrice) AS Revenue
FROM [dbo].[online_r]
GROUP BY Country
ORDER BY Revenue DESC;

--monthly revenue trend
SELECT MONTH(InvoiceDate) AS Month,
       SUM(Quantity * UnitPrice) AS Revenue
FROM [dbo].[online_r]
GROUP BY MONTH(InvoiceDate)
ORDER BY Month;

--repeat customers
SELECT CustomerID,
       COUNT(DISTINCT InvoiceNo) AS Orders
FROM [dbo].[online_r]
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo)> 1;

--which products are commonly purchased together
select top 10 a.Description as product1,
b.Description as product2,
count(*) as frequency
from [dbo].['Online Retail$'] a
join [dbo].['Online Retail$'] b
on a.InvoiceNo=b.InvoiceNo
and a.Description<b.Description
group by  a.Description,b.Description
order by frequency desc


--which products are returned most
SELECT top 10 Description,
       COUNT(*) AS Return_Count
FROM [dbo].['Online Retail$']
WHERE Quantity < 0
GROUP BY Description
ORDER BY Return_Count DESC

--countires with low revenue but high potential
SELECT Country,
       COUNT(DISTINCT CustomerID) AS Customers,
       ROUND(SUM(Quantity * UnitPrice),2) AS Revenue
FROM [dbo].['Online Retail$']
GROUP BY Country
ORDER BY Customers DESC;


--Which customers are high-value vs low-value?
SELECT top 10000 CustomerID,
       SUM(Quantity * UnitPrice) AS Revenue,
       CASE
           WHEN SUM(Quantity * UnitPrice) > 10000 THEN 'High Value'
           WHEN SUM(Quantity * UnitPrice) > 5000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS Customer_Type
FROM [dbo].[online_r]
GROUP BY CustomerID;

--How much customers spend per order?
SELECT ROUND(AVG(OrderRevenue),2) AS Avg_Order_Value
FROM (
    SELECT InvoiceNo,
           SUM(Quantity * UnitPrice) AS OrderRevenue
    FROM[dbo].[online_r]
    GROUP BY InvoiceNo
) t;

--Is revenue growing month-over-month?
SELECT MONTH(InvoiceDate) AS Month,
       ROUND(SUM(Quantity * UnitPrice),2) AS Revenue
FROM [dbo].[online_r]
GROUP BY MONTH(InvoiceDate) 
ORDER BY Month;