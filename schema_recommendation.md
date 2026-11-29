# Region schema recommendation

I recommend a `regions` table for each region's code, display name, and parent, with a `region_id` on `accounts` instead of `plays`. 

Because every listen adds a row to `plays`, storing a region value on every play would repeat it across millions of rows, increasing the data written and the size of any index on that column. The report would need an extra join through `accounts` to `regions`, but both tables are small compared with `plays`, so that cost should be pretty modest. 

Report A became faster when I indexed the columns it filters on. For this report, I would add an index to support the query as well. I would index `accounts(region_id)` to find listeners, then use the existing `idx_plays_user_played_at` to find their plays and tracks.

