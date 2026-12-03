#!/usr/bin/env node
/**
 * Setup admin user for local Supabase development
 * Usage: node scripts/setup-admin.js [password]
 * If password not provided, generates a secure random one
 */

const SUPABASE_URL = 'http://127.0.0.1:54321';
const SERVICE_ROLE_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImV4cCI6MTk4MzgxMjk5Nn0.EGIM96RAZx35lJzdJsyH-qQwv8Hdp7fsn3W0YpN81IU';
const ADMIN_EMAIL = 'admin@izgorenakademi.com';

async function fetch(url, options) {
  const response = await globalThis.fetch(url, options);
  if (!response.ok) {
    const text = await response.text();
    throw new Error(`HTTP ${response.status}: ${text}`);
  }
  return response.json();
}

function generatePassword() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*';
  let pwd = '';
  for (let i = 0; i < 16; i++) {
    pwd += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  return pwd;
}

async function main() {
  const password = process.argv[2] || generatePassword();

  const headers = {
    'apikey': SERVICE_ROLE_KEY,
    'Authorization': `Bearer ${SERVICE_ROLE_KEY}`,
    'Content-Type': 'application/json'
  };

  // Check if user exists
  let user;
  try {
    const users = await fetch(`${SUPABASE_URL}/auth/v1/admin/users`, { headers });
    user = users.users.find(u => u.email === ADMIN_EMAIL);
  } catch (e) {
    console.error('Failed to list users:', e.message);
    process.exit(1);
  }

  if (user) {
    // Update existing user
    console.log(`Updating existing admin user: ${user.id}`);
    await fetch(`${SUPABASE_URL}/auth/v1/admin/users/${user.id}`, {
      method: 'PUT',
      headers,
      body: JSON.stringify({ password, email_confirm: true })
    });
  } else {
    // Create new user
    console.log('Creating new admin user...');
    const result = await fetch(`${SUPABASE_URL}/auth/v1/admin/users`, {
      method: 'POST',
      headers,
      body: JSON.stringify({ email: ADMIN_EMAIL, password, email_confirm: true })
    });
    user = result;
  }

  // Ensure admin_profiles entry exists
  await fetch(`${SUPABASE_URL}/rest/v1/admin_profiles`, {
    method: 'POST',
    headers: { ...headers, 'Prefer': 'resolution=merge-duplicates' },
    body: JSON.stringify({ id: user.id, email: ADMIN_EMAIL, full_name: 'Admin Kullanıcı' })
  });

  // Verify login
  const anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0';
  const login = await fetch(`${SUPABASE_URL}/auth/v1/token?grant_type=password`, {
    method: 'POST',
    headers: { 'apikey': anonKey, 'Content-Type': 'application/json' },
    body: JSON.stringify({ email: ADMIN_EMAIL, password })
  });

  console.log('\n✓ Admin user ready');
  console.log(`  Email: ${ADMIN_EMAIL}`);
  console.log(`  Password: ${password}`);
  console.log(`  User ID: ${user.id}`);
  console.log('\nLogin verified:', login.access_token ? 'OK' : 'FAILED');
}

main().catch(e => {
  console.error('Error:', e.message);
  process.exit(1);
});