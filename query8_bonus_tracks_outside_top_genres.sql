-- Query 8 (BONUS): List tracks NOT in the top 5 genres by total duration
-- Identifies the 5 genres with the most total track time, then returns all tracks
-- that belong to any other genre.

SELECT
    t.TrackId,
    t.Name AS TrackName,
    g.Name AS GenreName,
    ROUND(t.Milliseconds / 60000.0, 2) AS DurationMinutes
FROM tracks t
JOIN genres g ON t.GenreId = g.GenreId
WHERE t.GenreId NOT IN (
    SELECT GenreId
    FROM tracks
    GROUP BY GenreId
    ORDER BY SUM(Milliseconds) DESC
    LIMIT 5
)
ORDER BY g.Name, t.Name;
