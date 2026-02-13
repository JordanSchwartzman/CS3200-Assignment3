-- Query 7 (BONUS): List customers who purchased longer-than-average tracks
-- Computes the average track duration (excluding outliers > 15 min), then finds
-- customers who bought tracks exceeding that average.

SELECT DISTINCT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email
FROM customers c
JOIN invoices i ON c.CustomerId = i.CustomerId
JOIN invoice_items ii ON i.InvoiceId = ii.InvoiceId
JOIN tracks t ON ii.TrackId = t.TrackId
WHERE t.Milliseconds > (
    SELECT AVG(Milliseconds)
    FROM tracks
    WHERE Milliseconds <= 900000
)
AND t.Milliseconds <= 900000
ORDER BY c.LastName, c.FirstName;
