-- The same index on two tables, built the default way (without CONCURRENTLY).
CREATE INDEX orders_created_at_idx ON orders (created_at);
CREATE INDEX customers_created_at_idx ON customers (created_at);
