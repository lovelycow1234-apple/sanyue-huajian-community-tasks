ALTER TABLE tasks ADD COLUMN contract_id TEXT;
ALTER TABLE tasks ADD COLUMN contract_renewal_date TEXT;

CREATE UNIQUE INDEX IF NOT EXISTS tasks_contract_cycle_active
  ON tasks (contract_id, contract_renewal_date)
  WHERE contract_id IS NOT NULL AND deleted_at IS NULL;

CREATE TABLE IF NOT EXISTS contracts (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  vendor TEXT NOT NULL DEFAULT '',
  renewal_date TEXT NOT NULL,
  details TEXT NOT NULL DEFAULT '',
  created_by TEXT NOT NULL REFERENCES users(id),
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL,
  is_active INTEGER NOT NULL DEFAULT 1
);

CREATE INDEX IF NOT EXISTS contracts_by_renewal_date
  ON contracts (is_active, renewal_date);

CREATE TABLE IF NOT EXISTS activity_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  actor_user_id TEXT REFERENCES users(id),
  actor_login TEXT NOT NULL,
  actor_job_title TEXT NOT NULL,
  action TEXT NOT NULL,
  target_type TEXT NOT NULL DEFAULT '',
  target_id TEXT NOT NULL DEFAULT '',
  details TEXT NOT NULL DEFAULT '',
  occurred_at INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS activity_log_by_time
  ON activity_log (occurred_at DESC, id DESC);
