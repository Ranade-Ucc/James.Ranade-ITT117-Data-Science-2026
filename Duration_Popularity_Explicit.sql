Select AVG(full_duration) AS Duration, album_name as Album, popularity AS Popularity, count(Proper_Track_ID) AS Number_of_Tracks, SUM(explicit) AS Explicity_Songs from Track_Metrics 
Where popularity > 80 
GROUP BY Album 
ORDER BY popularity DESC