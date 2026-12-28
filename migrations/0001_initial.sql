CREATE TABLE IF NOT EXISTS spotify_connections (
  discord_user_id TEXT PRIMARY KEY,
  spotify_user_id TEXT NOT NULL,
  encrypted_access_token TEXT NOT NULL,
  encrypted_refresh_token TEXT NOT NULL,
  access_token_expires_at INTEGER NOT NULL,
  scope TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS user_settings (
  discord_user_id TEXT PRIMARY KEY,
  selected_playlist_id TEXT,
  selected_playlist_name TEXT,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (discord_user_id) REFERENCES spotify_connections(discord_user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS spin_cycles (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  discord_user_id TEXT NOT NULL,
  playlist_id TEXT NOT NULL,
  cycle_number INTEGER NOT NULL,
  started_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(discord_user_id, playlist_id, cycle_number),
  FOREIGN KEY (discord_user_id) REFERENCES spotify_connections(discord_user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS spin_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  discord_user_id TEXT NOT NULL,
  playlist_id TEXT NOT NULL,
  cycle_number INTEGER NOT NULL,
  track_id TEXT NOT NULL,
  track_name TEXT NOT NULL,
  artist_name TEXT NOT NULL,
  album_art_url TEXT,
  spotify_url TEXT NOT NULL,
  spun_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (discord_user_id) REFERENCES spotify_connections(discord_user_id) ON DELETE CASCADE,
  UNIQUE(discord_user_id, playlist_id, cycle_number, track_id)
);
