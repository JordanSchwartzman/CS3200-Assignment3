-- Query 6: Creative GROUP BY Query
-- Finds the top 10 artists by total revenue generated from track sales.
-- Groups invoice line items by artist, counting distinct tracks sold and summing revenue.

SELECT
    ar.Name AS ArtistName,
    COUNT(DISTINCT t.TrackId) AS TracksSold,
    COUNT(ii.InvoiceLineId) AS TotalUnitsSold,
    ROUND(SUM(ii.UnitPrice * ii.Quantity), 2) AS TotalRevenue
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
JOIN invoice_items ii ON t.TrackId = ii.TrackId
GROUP BY ar.ArtistId, ar.Name
ORDER BY TotalRevenue DESC
LIMIT 10;
