CREATE TABLE news_feed (
    id           BIGSERIAL PRIMARY KEY,
    title        TEXT NOT NULL,
    content      TEXT NOT NULL,
    image_url    TEXT,
    is_published BOOLEAN NOT NULL DEFAULT false,
    scheduled_at TIMESTAMPTZ,
    published_at TIMESTAMP,
    created_at   TIMESTAMP NOT NULL DEFAULT NOW(),
    created_by   TEXT NOT NULL,
    updated_at   TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_by   TEXT NOT NULL,
    deleted_at   TIMESTAMP,
    deleted_by   TEXT
);