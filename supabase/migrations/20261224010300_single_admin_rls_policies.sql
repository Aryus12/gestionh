-- Migration: Single Administrator RLS Policies
-- This migration enforces single-administrator access control for H & H Gestion
-- Only one admin user is allowed, with full access to all modules

-- Function to check if the current user is the admin
CREATE OR REPLACE FUNCTION is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM profiles
    WHERE id = auth.uid()
    AND role = 'admin'
    AND is_active = true
  );
$$;

-- Function to ensure only one admin exists
CREATE OR REPLACE FUNCTION enforce_single_admin()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  admin_count integer;
BEGIN
  -- If setting role to admin, check if admin already exists
  IF NEW.role = 'admin' AND (TG_OP = 'INSERT' OR (TG_OP = 'UPDATE' AND OLD.role != 'admin')) THEN
    SELECT COUNT(*) INTO admin_count
    FROM profiles
    WHERE role = 'admin' AND is_active = true;
    
    IF admin_count > 0 THEN
      RAISE EXCEPTION 'Un seul administrateur est autorisé dans l''application.';
    END IF;
  END IF;
  
  RETURN NEW;
END;
$$;

-- Apply the trigger to profiles
DROP TRIGGER IF EXISTS enforce_single_admin_trigger ON profiles;
CREATE TRIGGER enforce_single_admin_trigger
  BEFORE INSERT OR UPDATE OF role ON profiles
  FOR EACH ROW
  EXECUTE FUNCTION enforce_single_admin();

-- Drop existing RLS policies on all tables and create new single-admin policies

-- Products table
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS products_select_policy ON products;
DROP POLICY IF EXISTS products_insert_policy ON products;
DROP POLICY IF EXISTS products_update_policy ON products;
DROP POLICY IF EXISTS products_delete_policy ON products;

CREATE POLICY products_select_policy ON products
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY products_insert_policy ON products
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY products_update_policy ON products
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY products_delete_policy ON products
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Categories table
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS categories_select_policy ON categories;
DROP POLICY IF EXISTS categories_insert_policy ON categories;
DROP POLICY IF EXISTS categories_update_policy ON categories;
DROP POLICY IF EXISTS categories_delete_policy ON categories;

CREATE POLICY categories_select_policy ON categories
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY categories_insert_policy ON categories
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY categories_update_policy ON categories
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY categories_delete_policy ON categories
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Suppliers table
ALTER TABLE suppliers ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS suppliers_select_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_insert_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_update_policy ON suppliers;
DROP POLICY IF EXISTS suppliers_delete_policy ON suppliers;

CREATE POLICY suppliers_select_policy ON suppliers
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY suppliers_insert_policy ON suppliers
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY suppliers_update_policy ON suppliers
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY suppliers_delete_policy ON suppliers
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Customers table
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS customers_select_policy ON customers;
DROP POLICY IF EXISTS customers_insert_policy ON customers;
DROP POLICY IF EXISTS customers_update_policy ON customers;
DROP POLICY IF EXISTS customers_delete_policy ON customers;

CREATE POLICY customers_select_policy ON customers
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY customers_insert_policy ON customers
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY customers_update_policy ON customers
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY customers_delete_policy ON customers
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Sales table
ALTER TABLE sales ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS sales_select_policy ON sales;
DROP POLICY IF EXISTS sales_insert_policy ON sales;
DROP POLICY IF EXISTS sales_update_policy ON sales;
DROP POLICY IF EXISTS sales_delete_policy ON sales;

CREATE POLICY sales_select_policy ON sales
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY sales_insert_policy ON sales
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY sales_update_policy ON sales
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY sales_delete_policy ON sales
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Sale items table
ALTER TABLE sale_items ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS sale_items_select_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_insert_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_update_policy ON sale_items;
DROP POLICY IF EXISTS sale_items_delete_policy ON sale_items;

CREATE POLICY sale_items_select_policy ON sale_items
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY sale_items_insert_policy ON sale_items
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY sale_items_update_policy ON sale_items
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY sale_items_delete_policy ON sale_items
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Expenses table
ALTER TABLE expenses ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS expenses_select_policy ON expenses;
DROP POLICY IF EXISTS expenses_insert_policy ON expenses;
DROP POLICY IF EXISTS expenses_update_policy ON expenses;
DROP POLICY IF EXISTS expenses_delete_policy ON expenses;

CREATE POLICY expenses_select_policy ON expenses
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY expenses_insert_policy ON expenses
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY expenses_update_policy ON expenses
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY expenses_delete_policy ON expenses
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Stock movements table
ALTER TABLE stock_movements ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS stock_movements_select_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_insert_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_update_policy ON stock_movements;
DROP POLICY IF EXISTS stock_movements_delete_policy ON stock_movements;

CREATE POLICY stock_movements_select_policy ON stock_movements
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY stock_movements_insert_policy ON stock_movements
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY stock_movements_update_policy ON stock_movements
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY stock_movements_delete_policy ON stock_movements
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Audit logs table
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS audit_logs_select_policy ON audit_logs;
DROP POLICY IF EXISTS audit_logs_insert_policy ON audit_logs;

CREATE POLICY audit_logs_select_policy ON audit_logs
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY audit_logs_insert_policy ON audit_logs
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

-- Settings table
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS settings_select_policy ON settings;
DROP POLICY IF EXISTS settings_insert_policy ON settings;
DROP POLICY IF EXISTS settings_update_policy ON settings;

CREATE POLICY settings_select_policy ON settings
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY settings_insert_policy ON settings
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

CREATE POLICY settings_update_policy ON settings
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

-- Profiles table (admin can manage but cannot create another admin)
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS profiles_select_policy ON profiles;
DROP POLICY IF EXISTS profiles_insert_policy ON profiles;
DROP POLICY IF EXISTS profiles_update_policy ON profiles;
DROP POLICY IF EXISTS profiles_delete_policy ON profiles;

CREATE POLICY profiles_select_policy ON profiles
  FOR SELECT
  TO authenticated
  USING (is_admin());

CREATE POLICY profiles_update_policy ON profiles
  FOR UPDATE
  TO authenticated
  USING (is_admin())
  WITH CHECK (is_admin());

CREATE POLICY profiles_delete_policy ON profiles
  FOR DELETE
  TO authenticated
  USING (is_admin());

-- Note: profiles insert is handled by the trigger enforce_single_admin_trigger
-- which prevents creating a second admin
CREATE POLICY profiles_insert_policy ON profiles
  FOR INSERT
  TO authenticated
  WITH CHECK (is_admin());

COMMENT ON FUNCTION is_admin() IS 'Vérifie si l''utilisateur authentifié est l''administrateur unique de l''application.';
COMMENT ON FUNCTION enforce_single_admin() IS 'Trigger qui empêche la création d''un deuxième administrateur.';
