-- A nullable column with no default changes only the catalog, and lock_timeout makes it give up instead of queueing.
SET lock_timeout = '5s';
ALTER TABLE orders ADD COLUMN gift_note text;
CREATE TABLE refund_reasons (id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, label text NOT NULL);
