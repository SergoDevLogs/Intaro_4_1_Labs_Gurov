CREATE TABLE box (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_weight NUMERIC(10, 2) NOT NULL
);

CREATE TABLE product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    weight NUMERIC(10, 2) NOT NULL,
    price NUMERIC(10, 2)
);

CREATE TABLE shipment (
    id SERIAL PRIMARY KEY,
    box_id INTEGER NOT NULL REFERENCES box(id),
    shipped_at TIMESTAMP DEFAULT NOW() NOT NULL
);

CREATE TABLE packing_item (
    id SERIAL PRIMARY KEY,
    shipment_id INTEGER NOT NULL REFERENCES shipment(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES product(id),
    quantity INTEGER NOT NULL
);


INSERT INTO box (name, max_weight) VALUES
    ('Коробка S', 2.00),
    ('Коробка M', 5.00),
    ('Коробка L', 15.00),
    ('Тубус', 3.00),
    ('Пакет курьерский', 1.50);

INSERT INTO product (name, weight, price) VALUES
    ('Кружка керамическая', 0.35, 450.00),
    ('Книга в твёрдом переплёте', 0.60, 890.00),
    ('Наушники беспроводные', 0.25, 3500.00),
    ('Термос металлический', 0.50, 1200.00),
    ('Блокнот А5', 0.20, 300.00);

INSERT INTO shipment (box_id) VALUES
    (1),
    (2),
    (3),
    (1),
    (5);

INSERT INTO packing_item (shipment_id, product_id, quantity) VALUES
    (1, 1, 2),
    (2, 2, 3),
    (3, 4, 4),
    (4, 3, 1),
    (5, 5, 5);


SELECT id, name, weight, price
FROM product
WHERE price > 500;


SELECT
    s.id AS shipment_id,
    b.name AS box_name,
    p.name AS product_name,
    pi.quantity
FROM shipment s
JOIN box b ON s.box_id = b.id
JOIN packing_item pi ON pi.shipment_id = s.id
JOIN product p ON pi.product_id = p.id;


UPDATE product
SET price = 500.00
WHERE id = 1;


DELETE FROM shipment
WHERE id = 5;
