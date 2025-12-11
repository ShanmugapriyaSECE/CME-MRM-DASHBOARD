-- Update pricol@gmail.com to admin role
-- Run this in Supabase SQL Editor

UPDATE auth.users
SET raw_user_meta_data = jsonb_set(
    COALESCE(raw_user_meta_data, '{}'::jsonb),
    '{role}',
    '"admin"'::jsonb
)
WHERE email = 'pricol@gmail.com';

-- Verify the update
SELECT 
    email,
    raw_user_meta_data->>'role' as role,
    raw_user_meta_data->>'name' as name
FROM auth.users
WHERE email = 'pricol@gmail.com';
