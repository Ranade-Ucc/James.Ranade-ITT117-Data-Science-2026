# **James.Ranade-ITT117-Data-Science-2026**
Project Repo For Spotify Music Dataset Visualization

**Demo Link:** 
https://public.tableau.com/views/SongInformation/GithubDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link

**Business Understanding:**
This project as tackled deduce if there was a correlation between how explicit a track, album or artist is and their overall popularity. 
The questions asked were; 
1.	What is the most explicit album in the data set?
2.	Who is the most explicit Artist within the data set?
3.	Does an explicit album or explicit artist contribute to their respective overall popularity?
4.	Does the length, loudness, explicity of a track or Album contribute to its popularity?

**Data Understanding:** This data set was chosen from Kaggle (https://www.kaggle.com/datasets/maharshipandya/-spotify-tracks-dataset) due to the fields and information that were present. It has the explicity, popularity and other fields needed to conduct a proper review. 

**Dashboard Screenshot**
<img width="1898" height="913" alt="Screenshot 2026-12-19 100000" src="https://github.com/user-attachments/assets/a6142587-a035-4f3b-909f-bc48be57c2a0" />

**Tools used:**

  1. Microsoft Excel 365 for data cleaning.
  2. SQL DB Browser for querying.
  3. Tableau for Data Visualization.

**Approach**
  1. The data was first loaded into Excel's power query for cleaning from the initial flat dataset table. This is were the fields were normalized with correct data types. The only duplicates that were removed at this point were the repeating track_id in the original dataset.

Excel Track Metrics Table
-----------------------------------------------------------------------------
    •	Album_ID - Text (Foreign Key)
    •	Artist_ID - Text (Foreign Key)
    •	Proper_Track_ID - Text (Foreign Key)
    •	Track_Energy - Text
    •	Artists - Text
    •	album_name - Text
    •	track_id - Text
    •	track_name - Text
    •	popularity – Whole number
    •	duration_ms – Whole number
    •	full_duration - Duration
    •	explicit – Whole number
    •	danceability - Decimal
    •	energy - Decimal
    •	key – Whole number
    •	loudness - Decimal
    •	mode - Whole
    •	speechiness - Decimal
    •	acousticness - Decimal
    •	instrumentalness - Decimal
    •	liveness	 - Decimal
    •	valence - Decimal
    •	tempo - Decimal
    •	time_signature - Whole number
    •	track_genre - Text
-----------------------------------------------------------------------------

Excel Albums Table
-----------------------------------------------------------------------------
    •	album_id - Text (Primary Key)
    •	album_name - Text
-----------------------------------------------------------------------------

Excel Artist Table
-----------------------------------------------------------------------------
    •	artist_id – Text (Primary Key)
    •	artists - Text
-----------------------------------------------------------------------------

Excel Tracks Table
-----------------------------------------------------------------------------
    •	Proper_Track_ID - Text (Primary Key)
    •	track_name - Text
-----------------------------------------------------------------------------

  2. Three tables were then made from the original dataset which were Artist, Album, Track & Track Metrics with their own IDs as primary keys. The duplicate records removed, unecessary columns removed and names normalized to "Capitalize Each Word" for each table.
  3. Calculation Columns: The tables were then loaded and calculated columns were added to track Metrics which were the primary keys of the other tables (Album, Artist and Tracks). This was done through XLookups e.g (=XLOOKUP([@[track_name]],Tracks!B:B,Tracks!A:A,"Could Not be Identified",-1)). A new calculated column was made for the duration_ms column called Full_duration to better display the length of a track and changed to MM:SS in the custom format options. Tying the properly made IDs to the track list makes querying data easier to do.
  4. Creation of a SQL Database and Tables in DB Browser by importing the export CSV's from excel.
-----------------------------------------------------------------------------
Create Track_Metrics Table
-----------------------------------------------------------------------------
    CREATE TABLE "Track_Metrics" (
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
  	FOREIGN KEY("Proper_Track_ID") REFERENCES "Tracks"("Proper_Track_ID"));
-----------------------------------------------------------------------------
Create Albums Table
-----------------------------------------------------------------------------
    CREATE TABLE "Albums"(
  	"album_id"	INTEGER,
  	"album_name"	TEXT,
  	PRIMARY KEY("album_id"));
------------------------------------------------------------------------------
Create Artist Table
------------------------------------------------------------------------------
    CREATE TABLE "Artists" (
  	"artist_id"	INTEGER,
  	"artists"	TEXT,
  	PRIMARY KEY("artist_id"));
------------------------------------------------------------------------------
Create Tacks
------------------------------------------------------------------------------
    CREATE TABLE "Tracks" (
  	"Proper_Track_ID"	INTEGER,
  	"track_name"	TEXT,
  	PRIMARY KEY("Proper_Track_ID"));
------------------------------------------------------------------------------

5. Query the database tables to uncover information about the tracks, albums and artists popularity.

Explicty of Tracks based on Duration and Popularity
------------------------------------------------------------------------------
    SELECT Track_Metrics.popularity AS Popularity, SUM(Track_Metrics.full_duration) AS Duration, AVG(Track_Metrics.explicit) AS AVG_Explicity FROM Track_Metrics 
    INNER JOIN Tracks on Track_Metrics.Proper_Track_ID = Tracks.Proper_Track_ID
    Group BY Track_Metrics.popularity
    Order BY Track_Metrics.popularity DESC
    
    --Checking to see if the most popular songs have an average Explicity and how long the are overall in length.
------------------------------------------------------------------------------

Extreme Energy Tracks
------------------------------------------------------------------------------
    Select DISTINCT album_id, album_name, Track_Energy From Track_Metrics 
    WHERE loudness > 0 
    AND tempo > 100 
    ORDER BY album_name ASC 
    --This was made to check which had high loudness and a fast tempo. This would be categorized as a high Energy Song without using just the energy column/field -- 
------------------------------------------------------------------------------

Most Explicit Artists
------------------------------------------------------------------------------
    Select Artists.artists AS Explicit_Artists, COUNT( DISTINCT Track_metrics.Proper_Track_ID) AS Amount_of_Explicit_Tracks FROM Track_Metrics RIGHT JOIN Artists on Track_Metrics.Artist_ID = Artists.artist_id
    WHERE explicit = 1 
    GROUP BY Artists.artists 
    ORDER BY Amount_of_Explicit_Tracks DESC;
    --This was made to find out which artist was the most explicit. 
------------------------------------------------------------------------------

Most Explicity Albums
------------------------------------------------------------------------------
    Select DISTINCT album_name AS Albums, COUNT( DISTINCT Proper_Track_ID) AS Amount_of_Explicit_Tracks, popularity AS Album_Popularity FROM Track_Metrics
    WHERE explicit = 1 
    GROUP BY album_name 
    ORDER BY Amount_of_Explicit_Tracks DESC;
    --This was made to find out which album had the most explicit songs on it. 
------------------------------------------------------------------------------

Most Explicity and Loud Artists
------------------------------------------------------------------------------
    Select DISTINCT Artists.artists,Track_Metrics.loudness,Track_Metrics.popularity,Track_Metrics.explicit from Track_Metrics LEFT JOIN Artists on Track_Metrics.artist_id = Artists.artist_id
    WHERE Track_Metrics.loudness > 0 AND Track_Metrics.explicit = 1
    GROUP BY Artists.artist_id
    ORDER BY Track_Metrics.popularity DESC
    --This was made to find out which track is the loudest, most explicit and most popular when the loudness is over 0. 
------------------------------------------------------------------------------

Duration_Popularity_Explicit
------------------------------------------------------------------------------
    Select AVG(full_duration) AS Duration, album_name as Album, popularity AS Popularity, count(Proper_Track_ID) AS Number_of_Tracks, SUM(explicit) AS Explicity_Songs from Track_Metrics 
    Where popularity > 80 
    GROUP BY Album 
    ORDER BY popularity DESC
    --Used to find out what the most popular songs are based on their average duration and explicity
------------------------------------------------------------------------------


6. After the data is gathered for each query, export the results as a CSV and import them into Tableau Desktop Public to create visualizations. Do this by first creating the visualizations from the data gathered and then add them to a Dashboard.
<img width="1547" height="988" alt="image" src="https://github.com/user-attachments/assets/bc6120eb-8ac7-4a4c-9b39-ac7e41b0e6d5" />

7. Publish to Tableau public and add the link to your GitHub Repo and you are finished. Do this by saving to the Tableau Public servers "Save to Tableau Public As"
<img width="291" height="240" alt="image" src="https://github.com/user-attachments/assets/b47a61e8-d997-46d3-bde8-3a8e63154384" />

**Status**
1. Completed.

**Data Ethics & Bias Audit**

With the data that has been discovered it can be misconstrued that the use of explicity lyrics or material in tracks would lead to a lower popularity overall for the music that is being made and streamed on Spotify. Spotify alone doesn’t give a full view of the music landscape worldwide. Popularity also isn’t only determined by explicity there are a lot of things that can affect it like marketing and genre as seen with the Iranian genre. This means that the finds show a small correlation within the dataset but isn’t proof that explicit music causes lower popularity overall.
