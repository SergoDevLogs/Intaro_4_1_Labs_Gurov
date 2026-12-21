CREATE TABLE transactions (
    id          serial PRIMARY KEY,
    created_at  timestamp NOT NULL DEFAULT now(),
    type        text NOT NULL CHECK (type IN ('purchase','refund')),
    amount      numeric(12,2) NOT NULL CHECK (amount > 0),
    description text
);

INSERT INTO transactions (created_at, type, amount, description) VALUES
('2024-01-01 10:00', 'purchase', 100.00, 'покупка в аптеке'),
('2024-01-02 11:00', 'purchase', 250.00, 'абонемент в спортзал'),
('2024-01-03 12:00', 'refund',    50.00, 'возврат в аптеке'),
('2024-01-04 13:00', 'purchase', 300.00, 'билет на поезд'),
('2024-01-05 14:00', 'purchase', 400.00, 'покупка билета в кино'),
('2024-01-06 15:00', 'refund',   150.00, 'возврат абонемента'),
('2024-01-07 16:00', 'purchase', 120.00, 'покупка в аптеке'),
('2024-01-08 17:00', 'purchase', 700.00, 'покупка авиабилета');

CREATE TABLE sport_events (
    id           serial PRIMARY KEY,
    sportsman_id int NOT NULL,
    sport_name   text NOT NULL,
    result       numeric(6,2) NOT NULL
);

INSERT INTO sport_events (sportsman_id, sport_name, result) VALUES
(1, 'шахматы',           9.5),
(2, 'шахматы',           8.0),
(3, 'шахматы',           9.5),
(4, 'настольный теннис', 7.0),
(5, 'настольный теннис', 8.5),
(6, 'настольный теннис', 8.5),
(7, 'плавание',          6.0),
(8, 'плавание',          7.5);

CREATE TABLE order_history (
    id          serial PRIMARY KEY,
    order_id    int NOT NULL,
    created_at  timestamp NOT NULL,
    field_name  text NOT NULL,
    old_value   text,
    new_value   text
);

INSERT INTO order_history (order_id, created_at, field_name, old_value, new_value) VALUES
(1, '2024-01-01 10:00', 'status_id', NULL,  '1'),
(1, '2024-01-01 10:30', 'status_id', '1',   '2'),
(1, '2024-01-01 11:00', 'status_id', '2',   '4'),
(2, '2024-01-02 09:00', 'status_id', NULL,  '1'),
(2, '2024-01-02 09:20', 'status_id', '1',   '2'),
(2, '2024-01-02 10:00', 'status_id', '2',   '5'),
(3, '2024-01-03 09:00', 'status_id', NULL,  '1'),
(3, '2024-01-03 09:10', 'status_id', '1',   '4');

-- Клиенты, визиты, страницы (3.2, 3.3)
CREATE TABLE customer (
    id          serial PRIMARY KEY,
    created_at  timestamp NOT NULL DEFAULT now(),
    first_name  text NOT NULL,
    last_name   text NOT NULL,
    phone       text,
    email       text UNIQUE
);

INSERT INTO customer (created_at, first_name, last_name, phone, email) VALUES
('2024-01-01', 'Иван',  'Петров',  '+79000000001', 'ivan@example.com'),
('2024-01-02', 'Мария', 'Сидорова','+79000000002', 'maria@example.com'),
('2024-01-03', 'Олег',  'Кузнецов','+79000000003', 'oleg@example.com');

CREATE TABLE customer_visit (
    id           serial PRIMARY KEY,
    customer_id  int NOT NULL REFERENCES customer(id),
    created_at   timestamp NOT NULL,
    visit_length int NOT NULL,
    landing_page text,
    exit_page    text,
    utm_source   text
);

INSERT INTO customer_visit (customer_id, created_at, visit_length, landing_page, exit_page, utm_source) VALUES
(1, '2024-01-10 10:00', 120, '/',      '/catalog', 'google'),
(1, '2024-01-11 12:00', 300, '/catalog','/cart',   'google'),
(2, '2024-01-10 11:00',  60, '/',      '/about',   'yandex'),
(2, '2024-01-12 15:00', 200, '/blog',  '/blog/1',  'vk'),
(3, '2024-01-11 09:00',  90, '/',      '/',        'google');

CREATE TABLE customer_visit_page (
    id           serial PRIMARY KEY,
    visit_id     int NOT NULL REFERENCES customer_visit(id) ON DELETE CASCADE,
    page         text NOT NULL,
    time_on_page int NOT NULL
);

INSERT INTO customer_visit_page (visit_id, page, time_on_page) VALUES
(1, '/',        30), (1, '/catalog', 90),
(2, '/catalog',120), (2, '/cart',   180),
(3, '/',        20), (3, '/about',   40),
(4, '/blog',    80), (4, '/blog/1', 120),
(5, '/',        90);

-- Заказы (3.1, 3.3)
CREATE TABLE "order" (
    id          serial PRIMARY KEY,
    created_at  timestamp NOT NULL,
    customer_id int REFERENCES customer(id),
    manager_id  int,
    status_id   int NOT NULL,
    is_paid     boolean NOT NULL DEFAULT false,
    total_sum   numeric(12,2) NOT NULL DEFAULT 0,
    utm_source  text
);

INSERT INTO "order" (created_at, customer_id, manager_id, status_id, is_paid, total_sum, utm_source) VALUES
('2024-01-15 10:00', 1, 10, 4, true,  500.00, 'google'),
('2024-01-16 11:00', 1, 10, 5, false, 300.00, 'google'),
('2024-01-17 12:00', 2, 11, 4, true,  800.00, 'yandex'),
('2024-01-18 13:00', 2, 11, 4, true,  450.00, 'vk'),
('2024-01-19 14:00', 3, 10, 5, false, 200.00, 'google'),
('2024-01-20 15:00', 3, 11, 4, true,  900.00, 'google');