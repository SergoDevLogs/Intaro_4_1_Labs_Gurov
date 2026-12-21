INSERT INTO standard_types (number_col, text_col, bool_col, date_col, time_col, timestamp_col)
VALUES (7, 'Планшет', true, '2025-01-18', '12:00:00', '2025-01-18 12:00:00');

SELECT *
FROM standard_types
WHERE number_col > 3
  AND text_col LIKE 'План%'
  AND bool_col = true
  AND date_col >= '2025-01-16'
  AND time_col < '15:00:00'
  AND timestamp_col > '2025-01-15 00:00:00';


INSERT INTO enum_types (name, kind)
VALUES ('Ящик', 'crate');

SELECT *
FROM enum_types
WHERE kind = 'crate';


INSERT INTO array_types (name, dimensions, tags)
VALUES ('Монитор', ARRAY[60, 40, 10], ARRAY['хрупкое', 'тяжёлое']);

SELECT *
FROM array_types
WHERE 40 = ANY(dimensions)
  AND tags @> ARRAY['хрупкое'];


INSERT INTO xml_json_types (name, xml_col, json_col, jsonb_col)
VALUES (
    'Сидоров Петр',
    xmlparse(document '<customer><phone>+79991112233</phone></customer>'),
    '{"city": "Казань", "address": "Баумана 1"}'::json,
    '{"city": "Казань", "address": "Баумана 1"}'::jsonb
);

SELECT *
FROM xml_json_types
WHERE xpath_exists('//phone[text()="+79991112233"]', xml_col)
  AND json_col->>'city' = 'Казань'
  AND jsonb_col @> '{"city": "Казань"}';


INSERT INTO composite_types (name, home_address)
VALUES ('Южный склад', ROW('Казань', 'Баумана', 1)::address_type);

SELECT *
FROM composite_types
WHERE (home_address).city = 'Москва'
  AND (home_address).house > 1;


INSERT INTO other_types (name, price, data, point_col, flags, uid)
VALUES (
    'Огромная',
    500.00::money,
    '\x414243'::bytea,
    point(10, 20),
    B'11001100',
    gen_random_uuid()
);

SELECT *
FROM other_types
WHERE price > 100::money
  AND data = '\x414243'::bytea
  AND point_col ~= point(10, 20)
  AND flags = B'11001100'
  AND uid IS NOT NULL
  AND uid != gen_random_uuid();
