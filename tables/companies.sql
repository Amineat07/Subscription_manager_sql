CREATE TABLE companies (
    id             BIGSERIAL PRIMARY KEY,
    owner_id       BIGINT REFERENCES users(id),
    company_name   TEXT NOT NULL,
    category       TEXT,
    contact_detail TEXT,
    link           TEXT,
    created_at     TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at     TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted_at     TIMESTAMP
);

