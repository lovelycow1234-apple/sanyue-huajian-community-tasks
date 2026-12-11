ALTER TABLE users ADD COLUMN job_title TEXT NOT NULL DEFAULT '未設定';

CREATE TABLE IF NOT EXISTS account_changes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  target_user_id TEXT NOT NULL REFERENCES users(id),
  actor_user_id TEXT NOT NULL REFERENCES users(id),
  field TEXT NOT NULL,
  old_value TEXT,
  new_value TEXT,
  changed_at INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS account_changes_by_time ON account_changes (changed_at DESC, id DESC);
