-- Query 5: Creative JOIN Query
-- Lists tracks with their album title, artist name, genre, and duration in minutes.
-- Joins tracks -> albums -> artists and tracks -> genres to build a complete picture.

SELECT
    t.Name AS TrackName,
    al.Title AS AlbumTitle,
    ar.Name AS ArtistName,
    g.Name AS Genre,
    ROUND(t.Milliseconds / 60000.0, 2) AS DurationMinutes
FROM tracks t
JOIN albums al ON t.AlbumId = al.AlbumId
JOIN artists ar ON al.ArtistId = ar.ArtistId
JOIN genres g ON t.GenreId = g.GenreId
ORDER BY ar.Name, al.Title, t.Name
LIMIT 50;
