-- Practice tables for Josh's SQL lessons (GTM Training chat).
-- Aligned 2026-12-18 to the SQL Practice Space, which is the source of
-- truth Josh sees and runs queries against. Show both tables at the
-- start of each SQL lesson from the joins lesson on.
-- Note: every contact has a company_id and every company has contacts,
-- so INNER and LEFT JOIN return identical rows on this data.

CREATE TABLE contacts (
  first_name TEXT,
  email TEXT,
  lifecycle_stage TEXT,
  business_unit TEXT,
  company_id INTEGER
);

INSERT INTO contacts VALUES
  ('Alex',  'alex@example.com',  'customer', 'Unit B', 2),
  ('Ben',   'ben@example.com',   'lead',     'Unit B', 2),
  ('Eva',   'eva@example.com',   'lead',     'Unit A', 1),
  ('Grace', 'grace@example.com', 'lead',     'Unit B', 3),
  ('Mia',   'mia@example.com',   'customer', 'Unit B', 2),
  ('Nina',  'nina@example.com',  'customer', 'Unit A', 1),
  ('Priya', 'priya@example.com', 'customer', 'Unit A', 3),
  ('Sam',   'sam@example.com',   'lead',     'Unit A', 1),
  ('Tom',   'tom@example.com',   'customer', 'Unit A', 3),
  ('Zara',  'zara@example.com',  'customer', 'Unit B', 2);

CREATE TABLE companies (
  id INTEGER,
  name TEXT,
  industry TEXT
);

INSERT INTO companies VALUES
  (1, 'Acme Widgets',      'Manufacturing'),
  (2, 'Northwind Traders', 'Retail'),
  (3, 'Globex',            'Technology');
