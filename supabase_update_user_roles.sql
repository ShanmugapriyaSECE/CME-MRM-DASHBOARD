-- Update User Metadata Roles in Supabase
-- This script helps you set roles for existing users

-- OPTION 1: Update a specific user's role by email
-- Replace 'user@example.com' with the actual email and 'admin'/'manager'/'user' with desired role

UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"admin"'::jsonb
)
WHERE email = 'user@example.com';

-- OPTION 2: Update multiple users at once
-- Example: Set specific emails to specific roles

-- Set admin role
UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"admin"'::jsonb
)
WHERE email IN ('admin@example.com', 'admin2@example.com');

-- Set manager role
UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"manager"'::jsonb
)
WHERE email IN ('manager@example.com', 'manager2@example.com');

-- Set user role (default)
UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"user"'::jsonb
)
WHERE email IN ('user@example.com', 'user2@example.com');

-- OPTION 3: View all users and their current roles
SELECT 
    id,
    email,
    raw_user_meta_data->>'role' as current_role,
    raw_user_meta_data->>'name' as name,
    created_at
FROM auth.users
ORDER BY created_at DESC;

-- OPTION 4: Set default role for all users who don't have one
UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"user"'::jsonb
)
WHERE raw_user_meta_data->>'role' IS NULL;

-- INSTRUCTIONS:
-- 1. Go to Supabase Dashboard > SQL Editor
-- 2. Use OPTION 3 first to see all users and their current roles
-- 3. Then use OPTION 1 or OPTION 2 to update specific users
-- 4. After updating, users need to log out and log back in for changes to take effect
