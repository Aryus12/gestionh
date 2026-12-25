const { createClient } = require('@supabase/supabase-js');
require('dotenv').config({ path: '.env.local' });

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  console.error('Erreur: Variables NEXT_PUBLIC_SUPABASE_URL et NEXT_PUBLIC_SUPABASE_ANON_KEY requises dans .env.local');
  process.exit(1);
}

const supabase = createClient(supabaseUrl, supabaseKey);

async function disableRLS() {
  console.log('Désactivation de RLS sur toutes les tables...');

  const tables = [
    'products',
    'categories',
    'suppliers',
    'customers',
    'sales',
    'sale_items',
    'expenses',
    'stock_movements',
    'audit_logs',
    'settings',
    'profiles'
  ];

  for (const table of tables) {
    try {
      const { data, error } = await supabase.rpc('exec_sql', {
        sql: `ALTER TABLE ${table} DISABLE ROW LEVEL SECURITY;`
      });

      if (error) {
        console.log(`⚠️  ${table}: ${error.message}`);
      } else {
        console.log(`✅ ${table}: RLS désactivé`);
      }
    } catch (e) {
      console.log(`⚠️  ${table}: ${e.message}`);
    }
  }

  console.log('\nTerminé! Essayez maintenant d\'enregistrer des données dans l\'application.');
}

disableRLS();
