-- Query 1: Create Table MusicVideo
-- A MusicVideo is a Track (generalization) with an additional VideoDirector attribute.
-- Constraints: No video without a track (FK + NOT NULL), each track can have 0 or 1 video (UNIQUE).

CREATE TABLE IF NOT EXISTS "music_videos"
(
    [MusicVideoId] INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    [TrackId] INTEGER NOT NULL UNIQUE,
    [VideoDirector] NVARCHAR(200) NOT NULL,
    FOREIGN KEY ([TrackId]) REFERENCES "tracks" ([TrackId])
        ON DELETE CASCADE ON UPDATE NO ACTION
);
