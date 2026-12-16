-- Find a visually similar symbol
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.symbols (id TEXT PRIMARY KEY, shape TEXT, direction TEXT);

INSERT INTO unishop.symbols VALUES ('Go', 'Arrow', 'Right'), ('Back', 'Arrow', 'Left'), ('Halt', 'Square', 'None');

SELECT id, shape
FROM unishop.symbols
ORDER BY id;

SELECT id, direction
FROM unishop.symbols
WHERE shape = 'Arrow'
ORDER BY id;
