-- 1. Show Turkish artists with their country

SELECT a.Name, c.Name
FROM Artist a
JOIN Country c ON a.Country_ID = c.ID
WHERE c.Name = 'Turkey';

-- 2. Show songs longer than 180 seconds with album and artist names

SELECT s.Title, al.Title, ar.Name
FROM Song s
JOIN Album al ON s.Album_ID = al.ID
JOIN Artist ar ON al.Artist_ID = ar.ID
WHERE s.Duration > 180;

-- 3. Count songs in each genre

SELECT Genre_ID, COUNT(*) AS Total_Songs
FROM Song
GROUP BY Genre_ID;

-- 4. Show genres with more than 3 songs

SELECT Genre_ID, COUNT(*) AS Total_Songs
FROM Song
GROUP BY Genre_ID
HAVING COUNT(*) > 3;

-- 5. Show songs longer than the average song duration

SELECT Title, Duration
FROM Song
WHERE Duration > (
    SELECT AVG(Duration)
    FROM Song
);

-- 6. Show artists who have albums

SELECT Name
FROM Artist
WHERE ID IN (
    SELECT Artist_ID
    FROM Album
);

-- 7. Show users who have listened to at least one song longer than their own average listening duration

SELECT u.Username
FROM Users u
WHERE EXISTS (
    SELECT 1
    FROM ListeningHistory lh
    WHERE lh.User_ID = u.ID
      AND lh.Listened_Duration > (
          SELECT AVG(lh2.Listened_Duration)
          FROM ListeningHistory lh2
          WHERE lh2.User_ID = u.ID
      )
);

-- 8. Update one song duration to the average duration of its genre

UPDATE Song s
SET Duration = (
    SELECT AVG(s2.Duration)
    FROM Song s2
    WHERE s2.Genre_ID = s.Genre_ID
)
WHERE s.ID = 1;

-- 9. Delete liked songs shorter than 150 seconds

DELETE FROM Liked_Song
WHERE Song_ID IN (
    SELECT ID
    FROM Song
    WHERE Duration < 150
);

-- 10. Show users who liked songs

SELECT Username
FROM Users
WHERE ID IN (
    SELECT User_ID
    FROM Liked_Song
);