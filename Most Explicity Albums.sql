Select DISTINCT album_name AS Albums, COUNT( DISTINCT Proper_Track_ID) AS Amount_of_Explicit_Tracks, popularity AS Album_Popularity FROM Track_Metrics
WHERE explicit = 1 
GROUP BY album_name 
ORDER BY Amount_of_Explicit_Tracks DESC;
--This was made to find out which album had the most explicit songs on it. 