Select DISTINCT Artists.artists,Track_Metrics.loudness,Track_Metrics.popularity,Track_Metrics.explicit from Track_Metrics LEFT JOIN Artists on Track_Metrics.artist_id = Artists.artist_id
WHERE Track_Metrics.loudness > 0 AND Track_Metrics.explicit = 1
GROUP BY Artists.artist_id
ORDER BY Track_Metrics.popularity DESC
--This was made to find out which track is the loudest, most explicit and most popular when the loudness is over 0. 