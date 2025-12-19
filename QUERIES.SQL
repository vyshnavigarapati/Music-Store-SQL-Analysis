-- Total Revenue
SELECT ROUND(SUM(Total), 2) AS total_revenue
FROM Invoice;

-- Revenue by Country
SELECT BillingCountry,
       ROUND(SUM(Total), 2) AS revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY revenue DESC;

-- Top 5 Genres by Revenue
SELECT Genre.Name AS genre,
       ROUND(SUM(InvoiceLine.UnitPrice * InvoiceLine.Quantity), 2) AS revenue
FROM InvoiceLine
JOIN Track ON InvoiceLine.TrackId = Track.TrackId
JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY revenue DESC
LIMIT 5;

-- Monthly Revenue Trend
SELECT strftime('%Y-%m', InvoiceDate) AS month,
       ROUND(SUM(Total), 2) AS revenue
FROM Invoice
GROUP BY month
ORDER BY month;