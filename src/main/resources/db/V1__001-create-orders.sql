CREATE TABLE orders (
    id                  UUID           PRIMARY KEY,
    customer_id         VARCHAR(64)    NOT NULL,
    status              VARCHAR(20)    NOT NULL,
    total_amount        NUMERIC(12,2)  NOT NULL,
    discount            NUMERIC(12,2)  NOT NULL DEFAULT 0,

    -- snapshot do endereço de entrega no momento da compra
    shipping_zip        VARCHAR(16)    NOT NULL,
    shipping_street     VARCHAR(255)   NOT NULL,
    shipping_number     VARCHAR(20)    NOT NULL,
    shipping_complement VARCHAR(100),
    shipping_city       VARCHAR(100),
    shipping_state      VARCHAR(2),

    expires_at          TIMESTAMPTZ,   -- expiração de pedido CREATED sem pagamento
    created_at          TIMESTAMPTZ    NOT NULL DEFAULT now(),
    updated_at          TIMESTAMPTZ    NOT NULL DEFAULT now(),
    version             BIGINT         NOT NULL DEFAULT 0,  -- lock otimista

    CONSTRAINT ck_orders_status
        CHECK (status IN ('CREATED','CONFIRMED','PAID','SHIPPED','DELIVERED','CANCELLED')),
    CONSTRAINT ck_orders_amounts
        CHECK (total_amount >= 0 AND discount >= 0)
);

CREATE INDEX idx_orders_customer_created ON orders (customer_id, created_at DESC);
CREATE INDEX idx_orders_status            ON orders (status);
CREATE INDEX idx_orders_expires_at        ON orders (expires_at) WHERE status = 'CREATED';

CREATE TABLE order_items (
    id          UUID           PRIMARY KEY,
    order_id    UUID           NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    product_id  VARCHAR(64)    NOT NULL,
    quantity    INTEGER        NOT NULL,
    unit_price  NUMERIC(12,2)  NOT NULL,   -- snapshot do preço do catálogo

    CONSTRAINT ck_order_items_quantity   CHECK (quantity > 0),
    CONSTRAINT ck_order_items_unit_price CHECK (unit_price >= 0)
);

CREATE INDEX idx_order_items_order_id ON order_items (order_id);

CREATE TABLE order_status_history (
    id           BIGINT       GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id     UUID         NOT NULL REFERENCES orders (id) ON DELETE CASCADE,
    from_status  VARCHAR(20),               -- nulo na criação do pedido
    to_status    VARCHAR(20)  NOT NULL,
    created_at   TIMESTAMPTZ  NOT NULL DEFAULT now()
);

CREATE INDEX idx_order_status_history_order ON order_status_history (order_id, created_at);

CREATE TABLE idempotency_keys (
    idempotency_key  VARCHAR(128)  PRIMARY KEY,
    request_hash     VARCHAR(64)   NOT NULL,
    response_status  INTEGER,
    response_body    JSONB,
    created_at       TIMESTAMPTZ   NOT NULL DEFAULT now()
);

-- Opcional: só necessária se mantiver o outbox pattern
CREATE TABLE outbox_events (
    id            UUID         PRIMARY KEY,
    aggregate_id  UUID         NOT NULL,
    type          VARCHAR(64)  NOT NULL,
    payload       JSONB        NOT NULL,
    published     BOOLEAN      NOT NULL DEFAULT FALSE,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    published_at  TIMESTAMPTZ
);

CREATE INDEX idx_outbox_pending ON outbox_events (created_at) WHERE published = FALSE;

--rollback DROP TABLE outbox_events;
--rollback DROP TABLE idempotency_keys;
--rollback DROP TABLE order_status_history;
--rollback DROP TABLE order_items;
--rollback DROP TABLE orders;
