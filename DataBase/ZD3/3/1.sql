SELECT ROW_NUMBER() OVER (ORDER BY id) AS row_num, *
FROM transactions ORDER BY id;