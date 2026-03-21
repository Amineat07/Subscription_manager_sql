CREATE TABLE tags (
    id         BIGSERIAL PRIMARY KEY,
    user_id    BIGINT REFERENCES users(id),
    tag_name   TEXT,
    color      TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);