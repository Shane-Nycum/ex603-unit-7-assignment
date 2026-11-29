-- Keep this index for Report B's date range.
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON public.plays (played_at);

-- Reports A and C search by listener and date. 
-- Including track_id lets the planner use an index-only scan and helps avoid heap reads.
CREATE INDEX IF NOT EXISTS idx_plays_user_played_at
ON public.plays (user_id, played_at)
INCLUDE (track_id);
