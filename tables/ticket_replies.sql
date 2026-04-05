CREATE TABLE ticket_replies (
    id          BIGSERIAL PRIMARY KEY,
    ticket_id   BIGINT NOT NULL REFERENCES tickets(id),
    user_id     BIGINT NOT NULL REFERENCES users(id),
    message     TEXT NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    created_by  TEXT NOT NULL
);