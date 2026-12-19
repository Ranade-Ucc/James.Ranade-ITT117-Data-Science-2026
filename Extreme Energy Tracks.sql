Select DISTINCT album_id, album_name, Track_Energy From Track_Metrics 
WHERE loudness > 0 
AND tempo > 100 
ORDER BY album_name ASC 
--This was made to check which had high loudness and a fast tempo. This would be categorized as a high Energy Song without using just the energy column/field -- 