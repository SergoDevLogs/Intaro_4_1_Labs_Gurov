CREATE EXTENSION IF NOT EXISTS pg_trgm;

DROP TABLE IF EXISTS packing_item, shipment, warehouse, customer, product, box, location CASCADE;
DROP VIEW IF EXISTS box1_3, box2_3 CASCADE;
DROP TABLE IF EXISTS api_response CASCADE;

CREATE TABLE location (
    id      serial PRIMARY KEY,
    type    varchar(20) NOT NULL CHECK (type IN ('warehouse', 'customer')),
    name    varchar(200) NOT NULL,
    address varchar(300) NOT NULL
);

CREATE TABLE box (
    id         serial PRIMARY KEY,
    name       varchar(100) NOT NULL,
    length     numeric(10,2) NOT NULL,
    width      numeric(10,2) NOT NULL,
    height     numeric(10,2) NOT NULL,
    max_weight numeric(10,2) NOT NULL
);

CREATE TABLE product (
    id         serial PRIMARY KEY,
    name       varchar(100) NOT NULL,
    weight     numeric(10,2) NOT NULL,
    is_fragile boolean DEFAULT false NOT NULL
);

CREATE TABLE customer (
    id          serial PRIMARY KEY,
    location_id integer NOT NULL REFERENCES location(id),
    phone       varchar(20),
    email       varchar(100)
);

CREATE TABLE warehouse (
    id          serial PRIMARY KEY,
    location_id integer NOT NULL REFERENCES location(id)
);

CREATE TABLE shipment (
    id             serial PRIMARY KEY,
    box_id         integer NOT NULL REFERENCES box(id),
    origin_id      integer NOT NULL REFERENCES location(id),
    destination_id integer NOT NULL REFERENCES location(id),
    shipped_at     timestamp DEFAULT now() NOT NULL
);

CREATE TABLE packing_item (
    id          serial PRIMARY KEY,
    shipment_id integer NOT NULL REFERENCES shipment(id),
    product_id  integer NOT NULL REFERENCES product(id),
    quantity    integer NOT NULL
);

CREATE VIEW box1_3 AS
    SELECT id, name, length, width, height, max_weight
    FROM box WHERE id = 1 OR id = 3;

CREATE VIEW box2_3 AS
    SELECT name AS box_name, length AS box_length
    FROM box WHERE id = 2 OR id = 3;

INSERT INTO location (type, name, address) VALUES
    ('warehouse', 'Главный', 'Ленина 1'),
    ('warehouse', 'Северный', 'Пушкина 10'),
    ('customer', 'Иванов Иван', 'Советская 5, кв. 10'),
    ('customer', 'Петрова Анна', 'Мира 12, кв. 3'),
    ('customer', 'ООО Ромашка', 'Тверская 8, офис 12');

INSERT INTO box (name, length, width, height, max_weight) VALUES
    ('Малая', 20.00, 15.00, 10.00, 5.00),
    ('Средняя', 40.00, 30.00, 20.00, 15.00),
    ('Большая', 60.00, 40.00, 40.00, 30.00);

INSERT INTO product (name, weight, is_fragile) VALUES
    ('Книга', 0.50, false),
    ('Ноутбук', 2.50, true),
    ('Телефон', 0.30, true),
    ('Наушники', 0.20, true),
    ('Монитор', 4.00, true),
    ('Томат', 1.50, false);

INSERT INTO customer (location_id, phone, email) VALUES
    (3, '+79001234567', 'ivanov@mail.ru'),
    (4, '+79007654321', 'petrova@mail.ru'),
    (5, '+74951234567', 'info@romashka.ru');

INSERT INTO warehouse (location_id) VALUES (1), (2);

INSERT INTO shipment (box_id, origin_id, destination_id, shipped_at) VALUES
    (1, 1, 3, '2026-09-28 09:43:44.990957'),
    (3, 1, 4, '2026-09-28 09:43:44.990957'),
    (1, 2, 3, '2026-09-28 09:43:44.990957'),
    (2, 1, 2, '2026-09-28 09:43:44.990957');

INSERT INTO packing_item (shipment_id, product_id, quantity) VALUES
    (2, 2, 2),
    (3, 3, 10),
    (1, 1, 20);

ALTER TABLE product
    ADD COLUMN active boolean NOT NULL DEFAULT true,
    ADD COLUMN sort integer,
    ADD COLUMN price numeric(10,2),
    ADD COLUMN code varchar(50);

UPDATE product SET
    sort = id,
    price = round((id * 150.5)::numeric, 2),
    code = 'ART-' || lpad(id::text, 5, '0'),
    active = true;

SELECT setval('product_id_seq', 6, true);

INSERT INTO product (name, weight, is_fragile, active, sort, price, code)
SELECT
    'Товар ' || g,
    round((random() * 100)::numeric, 2),
    (random() < 0.3),
    (random() < 0.9),
    g,
    round((random() * 100000)::numeric, 2),
    'ART-' || lpad((g + 6)::text, 5, '0')
FROM generate_series(1, 10000) AS g;

ANALYZE product;

SELECT * FROM product WHERE active = true AND id = 4;

SELECT id, code, name, price FROM product WHERE active = true ORDER BY sort LIMIT 100;

SELECT id, code, name, price FROM product WHERE active = true ORDER BY price DESC LIMIT 100;

SELECT id, code, name, price FROM product WHERE active = true AND id IN (1, 5, 7, 8, 10, 34) ORDER BY sort LIMIT 100;

SELECT id, code, name, price FROM product WHERE active = true AND name LIKE 'Товар 999%' LIMIT 100;

SELECT * FROM product WHERE active = true AND id > 9500 LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM product WHERE active = true AND id = 4;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true ORDER BY sort LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true ORDER BY price DESC LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true AND id IN (1, 5, 7, 8, 10, 34) ORDER BY sort LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true AND name LIKE 'Товар 999%' LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM product WHERE active = true AND id > 9500 LIMIT 100;

CREATE INDEX idx_product_active_sort ON product (active, sort);

CREATE INDEX idx_product_active_price ON product (active, price DESC);

CREATE INDEX idx_product_name_pattern ON product (name varchar_pattern_ops);

CREATE INDEX idx_product_name_hash ON product USING hash (name);

CREATE INDEX idx_product_name_trgm ON product USING gin (name gin_trgm_ops);

CREATE INDEX idx_product_id_brin ON product USING brin (id);

CREATE INDEX idx_product_active_partial ON product (sort) WHERE active = true;

ANALYZE product;

EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM product WHERE active = true AND id = 4;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true ORDER BY sort LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true ORDER BY price DESC LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true AND id IN (1, 5, 7, 8, 10, 34) ORDER BY sort LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, code, name, price FROM product WHERE active = true AND name LIKE 'Товар 999%' LIMIT 100;

EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM product WHERE active = true AND id > 9500 LIMIT 100;

CREATE TABLE api_response (
    id       serial PRIMARY KEY,
    endpoint varchar(200) NOT NULL,
    payload  jsonb NOT NULL
);

INSERT INTO api_response (endpoint, payload)
SELECT
    '/api/v1/boxes/' || g,
    CASE
        WHEN g % 100 = 0 THEN jsonb_build_object('error', 'timeout', 'code', 504, 'detail', 'Превышено время ожидания', 'box_id', g)
        ELSE jsonb_build_object('status', 'ok', 'box_id', g, 'volume', (random() * 100)::int)
    END
FROM generate_series(1, 10000) AS g;

CREATE INDEX idx_api_response_payload_gin ON api_response USING gin (payload);

ANALYZE api_response;

EXPLAIN (ANALYZE, BUFFERS) SELECT id, endpoint, payload FROM api_response WHERE payload ? 'error';

SELECT count(*) FROM api_response WHERE payload ? 'error';
