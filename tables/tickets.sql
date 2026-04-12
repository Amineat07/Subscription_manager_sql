CREATE TABLE tickets (
    id          BIGSERIAL PRIMARY KEY,
    user_id     BIGINT REFERENCES users(id),
    title       TEXT NOT NULL,
    type        TEXT NOT NULL DEFAULT 'other' CHECK (type IN ('bug report', 'feature request', 'billing issue', 'other')),
    description TEXT NOT NULL,
    link        TEXT,
    priority    TEXT NOT NULL CHECK (priority IN ('low', 'medium', 'high')),
    status      TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'in_progress', 'closed')),
    created_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    created_by  TEXT NOT NULL,
    updated_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_by  TEXT NOT NULL,
    deleted_at  TIMESTAMP,
    deleted_by  TEXT
);
