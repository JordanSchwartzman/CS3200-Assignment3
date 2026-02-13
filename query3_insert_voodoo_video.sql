-- Query 3: Insert a video for the track "Voodoo" without knowing the TrackId
-- Uses a subquery to look up the TrackId by track name, then inserts the music video.

INSERT INTO music_videos (TrackId, VideoDirector)
SELECT TrackId, 'Spike Lee'
FROM tracks
WHERE Name = 'Voodoo';
