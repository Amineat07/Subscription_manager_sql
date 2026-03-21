CREATE TABLE subscriptions (
    id                  BIGSERIAL PRIMARY KEY,
    company_id          BIGINT REFERENCES companies(id),
    user_id             BIGINT REFERENCES users(id),
    tag_id              BIGINT REFERENCES tags(id)
    subscription_name   TEXT NOT NULL,
    typ                 TEXT NOT NULL CHECK (typ IN ('contract', 'subscription')),
    contract_number     TEXT,
    costumer_number     TEXT,
    contract_start_date DATE,
    contract_end_date   DATE,
    cancellation_period INTEGER,
    payment_method      TEXT,
    billing_date        INTEGER CHECK (billing_date BETWEEN 1 AND 31),
    billing_period      TEXT CHECK (billing_period IN ('weekly', 'monthly', 'quarterly', 'yearly')),
    price               DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    note                TEXT,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    created_by TEXT,
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_by TEXT,
    deleted_at          TIMESTAMP,
    deleted_by TEXT
);