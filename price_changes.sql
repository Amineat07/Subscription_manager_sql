CREATE TABLE price_changes (
    id              BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT REFERENCES subscriptions(id),
    old_price       DECIMAL(10, 2) CHECK (old_price >= 0),
    new_price       DECIMAL(10, 2) NOT NULL CHECK (new_price >= 0),
    effective_date  DATE,
    reason          TEXT,
    created_at      TIMESTAMP NOT NULL DEFAULT NOW()
);