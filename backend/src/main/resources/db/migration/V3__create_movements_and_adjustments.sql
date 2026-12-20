CREATE TABLE stock_movement
(
    id           BIGSERIAL PRIMARY KEY,
    type         VARCHAR(20) NOT NULL
        CHECK (type IN ('ENTRY', 'EXIT', 'ADJUSTMENT', 'TRANSFER_IN', 'TRANSFER_OUT')),
    warehouse_id BIGINT      NOT NULL REFERENCES warehouse (id),
    product_id   BIGINT      NOT NULL REFERENCES product (id),
    quantity     INTEGER     NOT NULL,
    user_id      BIGINT      NOT NULL REFERENCES app_user (id),
    reason       VARCHAR(255),
    transfer_id  UUID,
    created_at   TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT quantity_matches_type CHECK (
        (type IN ('ENTRY', 'TRANSFER_IN') AND quantity > 0) OR
        (type IN ('EXIT', 'TRANSFER_OUT') AND quantity < 0) OR
        (type = 'ADJUSTMENT' AND quantity <> 0)
        )
);

CREATE INDEX idx_movement_warehouse_date ON stock_movement (warehouse_id, created_at);
CREATE INDEX idx_movement_product ON stock_movement (product_id);

CREATE TABLE adjustment_request
(
    id               BIGSERIAL PRIMARY KEY,
    warehouse_id     BIGINT       NOT NULL REFERENCES warehouse (id),
    product_id       BIGINT       NOT NULL REFERENCES product (id),
    counted_quantity INTEGER      NOT NULL CHECK (counted_quantity >= 0),
    reason           VARCHAR(255) NOT NULL,
    status           VARCHAR(20)  NOT NULL DEFAULT 'PENDING'
        CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    requested_by     BIGINT       NOT NULL REFERENCES app_user (id),
    reviewed_by      BIGINT REFERENCES app_user (id),
    created_at       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reviewed_at      TIMESTAMP
);