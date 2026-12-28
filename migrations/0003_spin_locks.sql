CREATE TABLE IF NOT EXISTS spin_locks (
  discord_user_id TEXT NOT NULL,
  playlist_id TEXT NOT NULL,
  expires_at INTEGER NOT NULL,
  PRIMARY KEY (discord_user_id, playlist_id)
);
