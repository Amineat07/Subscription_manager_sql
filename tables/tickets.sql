CREATE TABLE tickets (
    id          BIGSERIAL PRIMARY KEY,
    user_id     BIGINT REFERENCES users(id),
    title       TEXT NOT NULL,
    description TEXT NOT NULL,
    link        TEXT,
    priority    TEXT NOT NULL CHECK (priority IN ('low', 'medium', 'high')),
    created_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    created_by  BIGINT REFERENCES users(id),
    updated_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_by  BIGINT REFERENCES users(id),
    deleted_at  TIMESTAMP,
    deleted_by  BIGINT REFERENCES users(id)
);