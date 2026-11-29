-- The query is unchanged from before.
-- The index on user_id and played_at lets PostgreSQL find this listener's
-- newest plays without searching through other listeners' plays.
-- Including track_id in the index enables an index-only scan and helps avoid heap reads.
SELECT p.played_at, s.title
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
ORDER BY p.played_at DESC
LIMIT 50;
