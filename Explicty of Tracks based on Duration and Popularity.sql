Select Track_Metrics.popularity AS Popularity, SUM(Track_Metrics.full_duration) AS Duration, AVG(Track_Metrics.explicit) AS AVG_Explicity FROM Track_Metrics 
INNER JOIN Tracks on Track_Metrics.Proper_Track_ID = Tracks.Proper_Track_ID
Group BY Track_Metrics.popularity
Order BY Track_Metrics.popularity DESC

--Checking to see if the most popular songs have an average Explicity and how long the are overall in length.