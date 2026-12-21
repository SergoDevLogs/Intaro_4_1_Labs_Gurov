SELECT ROW_NUMBER() OVER (PARTITION BY type ORDER BY created_at, id) AS num_in_group, *
FROM transactions ORDER BY type, num_in_group;