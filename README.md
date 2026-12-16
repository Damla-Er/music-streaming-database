# Music Streaming Database (Spotify-inspired)

A relational database for a Spotify-like music streaming platform. Users can listen to songs and podcasts, create and share playlists, like songs, follow artists, and manage paid subscriptions.

Built as a university project for the Databases course at the Polish-Japanese Academy of Information Technology (PJAIT), Warsaw.

**Tools:** Oracle SQL · DataGrip · Redgate Data Modeler

## ER Diagram

![ER Diagram](er-diagram.png)

## Files

| File | Contents |
|---|---|
| `create_and_insert.sql` | Creates all 16 tables and fills them with sample data (160+ rows) |
| `queries.sql` | 10 example queries: joins, aggregation, subqueries, `UPDATE` and `DELETE` |
| `er-diagram.png` | Entity-relationship diagram |

## Tables

| Table | Description |
|---|---|
| `Users` | Application users with username, email, registration date, and country |
| `Country` | Countries of users and artists |
| `Artist` | Music artists |
| `Album` | Albums released by artists |
| `Song` | Songs with title and duration, linked to an album and a genre |
| `Genre` | Music categories such as Pop, K-Pop, Rock, Dance |
| `Podcast` | Podcasts published by artists |
| `Playlist` | Playlists created by users |
| `Subscription_Type` | Plan types: Free, Premium, Family |
| `Subscription` | A user's subscription periods |
| `Payment` | Payments made for subscriptions |
| `ListeningHistory` | Which songs users played, when, and for how long |
| `Playlist_Song` | Joining table: playlists ↔ songs |
| `Playlist_User` | Joining table: users ↔ playlists they can access |
| `Liked_Song` | Joining table: users ↔ liked songs |
| `Followed_Artist` | Joining table: users ↔ followed artists |

## Design Highlights

- **Many-to-many relationships** (playlist contents, shared playlists, liked songs, followed artists) are resolved with joining tables that use composite primary keys.
- **Lookup tables** (`Country`, `Genre`, `Subscription_Type`) avoid repeating text values and keep data consistent.
- **Historical data** is kept separately: a user can have many subscription records and payments over time, and every play is stored in `ListeningHistory`.

## Example Queries

The queries in `queries.sql` cover:

1. Artists from a selected country (`JOIN`)
2. Songs longer than 3 minutes with album and artist names (multi-table `JOIN`)
3. Number of songs in each genre (`GROUP BY`)
4. Genres with more than 3 songs (`HAVING`)
5. Songs longer than the average duration (subquery)
6. Artists who have at least one album (`IN` subquery)
7. Users who listened to a song for longer than their own average (correlated subquery with `EXISTS`)
8. Setting a song's duration to its genre's average (`UPDATE` with correlated subquery)
9. Removing likes for songs shorter than 150 seconds (`DELETE` with subquery)
10. Users who have liked at least one song

Example — users who listened longer than their own average:

```sql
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
```

## How to Run

1. Open an Oracle database connection (e.g. in DataGrip or SQL Developer).
2. Run `create_and_insert.sql` to create the tables and load the sample data.
3. Run the queries in `queries.sql` one by one.

Note: queries 8 and 9 change data (`UPDATE` / `DELETE`). Run them last, or re-run `create_and_insert.sql` afterwards to restore the original data.
