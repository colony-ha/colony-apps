CREATE TABLE IF NOT EXISTS apps (
  id TEXT PRIMARY KEY NOT NULL,
  name TEXT NOT NULL,
  image_data TEXT NOT NULL,
  download_url TEXT NOT NULL,
  created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_apps_created_at ON apps(created_at DESC);