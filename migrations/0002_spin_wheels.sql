CREATE TABLE IF NOT EXISTS spin_wheels (
  id TEXT PRIMARY KEY,
  discord_user_id TEXT NOT NULL,
  tracks_json TEXT NOT NULL,
  winner_index INTEGER NOT NULL,
  winner_track_id TEXT NOT NULL,
  expires_at INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (discord_user_id) REFERENCES spotify_connections(discord_user_id) ON DELETE CASCADE
);
CREATE INDEX IF NOT EXISTS idx_spin_wheels_expiry ON spin_wheels(expires_at);
