-- Migration: Create missing tables and enable simplified RLS
-- This script creates all necessary tables and applies RLS policies

-- Drop restrictive functions if they exist
DROP FUNCTION IF EXISTS is_admin();
DROP FUNCTION IF EXISTS enforce_single_admin();
DROP TRIGGER IF EXISTS enforce_single_admin_trigger ON profiles;

-- Remove role constraint if it exists
ALTER TABLE profiles DROP CONSTRAINT IF EXISTS check_role_admin;

-- Create settings table if it doesn't exist
CREATE TABLE IF NOT EXISTS settings (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  company_name text,
  currency text DEFAULT 'XOF',
  address text,
  phone text,
  email text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Insert default settings if empty
INSERT INTO settings (company_name, currency, address, phone, email)
VALUES ('H & H Gestion', 'XOF', '', '', '')
ON CONFLICT DO NOTHING;

-- Now apply RLS policies to all tables
-- Products table
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS products_select_policy ON products;
DROP POLICY IF EXISTS products_insert_policy ON products;
DROP POLICY IF EXISTS products_update_policy ON products;
DROP POLICY IF EXISTS products_delete_policy ON products;

CREATE POLICY products_select_policy ON products
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY products_insert_policy ON products
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY products_update_policy ON products
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY products_delete_policy ON products
  FOR DELETE
  TO authenticated
  USING (true);

-- Categories table
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS categories_select_policy ON categories;
DROP POLICY IF EXISTS categories_insert_policy ON categories;
DROP POLICY IF EXISTS categories_update_policy ON categories;
DROP POLICY IF EXISTS categories_delete_policy ON categories;

CREATE POLICY categories_select_policy ON categories
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY categories_insert_policy ON categories
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY categories_update_policy ON categories
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY categories_delete_policy ON categories
  FOR DELETE
  TO authenticated
  USING (true);

-- Suppliers table
ALTER TABLE suppliers ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS suppliers_select_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_insert_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_update_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_delete_policy ON suppliers;

CREATE POLICY suppliers_select_policy ON suppliers
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY suppliers_insert_policy ON suppliers
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY suppliers_update_policy ON suppliers
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY suppliers_delete_policy ON suppliers
  FOR DELETE
  TO authenticated
  USING (true);

-- Customers table
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS customers_select_policy ON customers;
DROP POLICY IF EXISTS customers_insert_policy ON customers;
DROP POLICY IF EXISTS customers_update_policy ON customers;
DROP POLICY IF EXISTS customers_delete_policy ON customers;

CREATE POLICY customers_select_policy ON customers
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY customers_insert_policy ON customers
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY customers_update_policy ON customers
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY customers_delete_policy ON customers
  FOR DELETE
  TO authenticated
  USING (true);

-- Sales table
ALTER TABLE sales ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS sales_select_policy ON sales;
DROP POLICY IF EXISTS sales_insert_policy ON sales;
DROP POLICY IF EXISTS sales_update_policy ON sales;
DROP POLICY IF EXISTS sales_delete_policy ON sales;

CREATE POLICY sales_select_policy ON sales
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY sales_insert_policy ON sales
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY sales_update_policy ON sales
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY sales_delete_policy ON sales
  FOR DELETE
  TO authenticated
  USING (true);

-- Sale items table
ALTER TABLE sale_items ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS sale_items_select_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_insert_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_update_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_delete_policy ON sale_items;

CREATE POLICY sale_items_select_policy ON sale_items
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY sale_items_insert_policy ON sale_items
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY sale_items_update_policy ON sale_items
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY sale_items_delete_policy ON sale_items
  FOR DELETE
  TO authenticated
  USING (true);

-- Expenses table
ALTER TABLE expenses ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS expenses_select_policy ON expenses;
DROP POLICY IF EXISTS expenses_insert_policy ON expenses;
DROP POLICY IF EXISTS expenses_update_policy ON expenses;
DROP POLICY IF EXISTS expenses_delete_policy ON expenses;

CREATE POLICY expenses_select_policy ON expenses
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY expenses_insert_policy ON expenses
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY expenses_update_policy ON expenses
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY expenses_delete_policy ON expenses
  FOR DELETE
  TO authenticated
  USING (true);

-- Stock movements table
ALTER TABLE stock_movements ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS stock_movements_select_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_insert_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_update_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_delete_policy ON stock_movements;

CREATE POLICY stock_movements_select_policy ON stock_movements
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY stock_movements_insert_policy ON stock_movements
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY stock_movements_update_policy ON stock_movements
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY stock_movements_delete_policy ON stock_movements
  FOR DELETE
  TO authenticated
  USING (true);

-- Audit logs table
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS audit_logs_select_policy ON audit_logs;
DROP POLICY IF EXISTS audit_logs_insert_policy ON audit_logs;

CREATE POLICY audit_logs_select_policy ON audit_logs
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY audit_logs_insert_policy ON audit_logs
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Settings table
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS settings_select_policy ON settings;
DROP POLICY IF EXISTS settings_insert_policy ON settings;
DROP POLICY IF EXISTS settings_update_policy ON settings;

CREATE POLICY settings_select_policy ON settings
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY settings_insert_policy ON settings
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY settings_update_policy ON settings
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

-- Profiles table
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS profiles_select_policy ON profiles;
DROP POLICY IF EXISTS profiles_insert_policy ON profiles;
DROP POLICY IF EXISTS profiles_update_policy ON profiles;
DROP POLICY IF EXISTS profiles_delete_policy ON profiles;

CREATE POLICY profiles_select_policy ON profiles
  FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY profiles_insert_policy ON profiles
  FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY profiles_update_policy ON profiles
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY profiles_delete_policy ON profiles
  FOR DELETE
  TO authenticated
  USING (true);
