-- Migration: Disable Public Signup and Cleanup Multi-User Features
-- This migration disables public signup and cleans up role-related data

-- Ensure the settings table exists with the correct structure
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

-- Create a default settings row if none exists
INSERT INTO settings (company_name, currency, address, phone, email)
VALUES ('H & H Gestion', 'XOF', '', '', '')
ON CONFLICT DO NOTHING;

-- Note: To disable public signup in Supabase Auth, this must be done in the Supabase Dashboard:
-- 1. Go to Authentication > Providers > Email
-- 2. Disable "Enable Email signups"
-- 3. Only the admin can be created via the Supabase Dashboard "Add user" feature

COMMENT ON TABLE settings IS 'Paramètres globaux de l''application.';
