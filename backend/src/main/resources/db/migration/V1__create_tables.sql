CREATE TABLE warehouse (
  id      BIGSERIAL    PRIMARY KEY,
  name    VARCHAR(100) NOT NULL UNIQUE,
  address VARCHAR(255),
                           active  BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE app_user (
   id            BIGSERIAL    PRIMARY KEY,
   full_name     VARCHAR(120) NOT NULL,
   email         VARCHAR(150) NOT NULL UNIQUE,
   password_hash VARCHAR(100) NOT NULL,
   role          VARCHAR(20)  NOT NULL
    CHECK (role IN ('ADMIN', 'SUPERVISOR', 'WAREHOUSE_KEEPER')),
    warehouse_id  BIGINT       REFERENCES warehouse (id),
    active        BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT keeper_needs_warehouse
    CHECK (role <> 'WAREHOUSE_KEEPER' OR warehouse_id IS NOT NULL)
);