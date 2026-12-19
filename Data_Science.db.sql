BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Albums" (
	"album_id"	INTEGER,
	"album_name"	TEXT,
	PRIMARY KEY("album_id")
);
CREATE TABLE IF NOT EXISTS "Artists" (
	"artist_id"	INTEGER,
	"artists"	TEXT,
	PRIMARY KEY("artist_id")
);
CREATE TABLE IF NOT EXISTS "Track_Metrics" (
	"Album_ID"	INTEGER,
	"Artist_ID"	INTEGER,
	"Proper_Track_ID"	INTEGER,
	"Track_Energy"	TEXT,
	"artists"	TEXT,
	"album_name"	TEXT,
	"track_id"	TEXT,
	"track_name"	TEXT,
	"popularity"	INTEGER,
	"duration_ms"	INTEGER,
	"full_duration"	TEXT,
	"explicit"	INTEGER,
	"danceability"	REAL,
	"energy2"	REAL,
	"key"	INTEGER,
	"loudness"	REAL,
	"mode"	INTEGER,
	"speechiness"	REAL,
	"acousticness"	REAL,
	"instrumentalness"	REAL,
	"liveness"	REAL,
	"valence"	REAL,
	"tempo"	REAL,
	"time_signature"	INTEGER,
	"track_genre"	TEXT,
	FOREIGN KEY("Album_ID") REFERENCES "Albums"("album_id"),
	FOREIGN KEY("Artist_ID") REFERENCES "Artists"("artist_id"),
	FOREIGN KEY("Proper_Track_ID") REFERENCES "Tracks"("Proper_Track_ID")
);
CREATE TABLE IF NOT EXISTS "Tracks" (
	"Proper_Track_ID"	INTEGER,
	"track_name"	TEXT,
	PRIMARY KEY("Proper_Track_ID")
);
COMMIT;
