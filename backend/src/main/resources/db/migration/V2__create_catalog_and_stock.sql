CREATE TABLE category
(
    id     BIGSERIAL PRIMARY KEY,
    name   VARCHAR(100) NOT NULL UNIQUE,
    fields JSONB        NOT NULL DEFAULT '[]',
    active BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE warehouse_category
(
    warehouse_id BIGINT NOT NULL REFERENCES warehouse (id),
    category_id  BIGINT NOT NULL REFERENCES category (id),
    PRIMARY KEY (warehouse_id, category_id)
);

CREATE TABLE product
(
    id          BIGSERIAL PRIMARY KEY,
    category_id BIGINT         NOT NULL REFERENCES category (id),
    code        VARCHAR(50)    NOT NULL UNIQUE,
    name        VARCHAR(150)   NOT NULL,
    price       NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    min_stock   INTEGER        NOT NULL DEFAULT 0 CHECK (min_stock >= 0),
    attributes  JSONB          NOT NULL DEFAULT '{}',
    active      BOOLEAN        NOT NULL DEFAULT TRUE
);

CREATE TABLE stock
(
    warehouse_id BIGINT  NOT NULL REFERENCES warehouse (id),
    product_id   BIGINT  NOT NULL REFERENCES product (id),
    quantity     INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    PRIMARY KEY (warehouse_id, product_id)
);