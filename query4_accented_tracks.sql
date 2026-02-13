-- Query 4: List all tracks that have an accented character in the name
-- Filters for tracks containing any of: á, é, í, ó, ú (acute accents).

SELECT TrackId, Name
FROM tracks
WHERE Name LIKE '%á%'
   OR Name LIKE '%é%'
   OR Name LIKE '%í%'
   OR Name LIKE '%ó%'
   OR Name LIKE '%ú%';
