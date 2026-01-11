CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS prices (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_name TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK (price > 0),
  supermarket TEXT NOT NULL,
  zone TEXT NOT NULL,
  observed_at DATE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_prices_product
  ON prices (LOWER(product_name));

CREATE INDEX IF NOT EXISTS idx_prices_zone
  ON prices (LOWER(zone));

CREATE INDEX IF NOT EXISTS idx_prices_created
  ON prices (created_at);

