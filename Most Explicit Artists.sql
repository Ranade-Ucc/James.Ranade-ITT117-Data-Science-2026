Select Artists.artists AS Explicit_Artists, COUNT( DISTINCT Track_metrics.Proper_Track_ID) AS Amount_of_Explicit_Tracks FROM Track_Metrics RIGHT JOIN Artists on Track_Metrics.Artist_ID = Artists.artist_id
WHERE explicit = 1 
GROUP BY Artists.artists 
ORDER BY Amount_of_Explicit_Tracks DESC;
--This was made to find out which artist was the most explicit. 