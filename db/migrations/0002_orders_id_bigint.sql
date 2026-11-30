-- orders.id is an integer, which stops at 2,147,483,647. The usual fix, written the usual way:
ALTER TABLE orders ALTER COLUMN id TYPE bigint;
