# Fix: "Email address is invalid" Error in Supabase

## The Problem
You're getting "Email address 'priya@gmail.com' is invalid" when trying to create users. This is a **Supabase configuration issue**.

## Solution Steps

### Step 1: Check Email Auth Settings in Supabase Dashboard

1. Go to your Supabase Dashboard: https://supabase.com/dashboard
2. Select your project: `csobvulmbinpcmhemskk`
3. Navigate to **Authentication** → **Providers** → **Email**
4. Check these settings:

   **Important Settings to Verify:**
   - ✅ **Enable Email provider** should be ON
   - ✅ **Confirm email** should be OFF (or you'll need email confirmation)
   - ✅ **Secure email change** - can be ON or OFF
   - ❌ **Email domain allowlist** - should be EMPTY or include "gmail.com"

### Step 2: Check if User Already Exists

1. In Supabase Dashboard, go to **Authentication** → **Users**
2. Search for "priya@gmail.com"
3. If the user exists:
   - **Option A**: Delete the existing user
   - **Option B**: Just use LOGIN instead of creating a new user

### Step 3: Check Email Domain Restrictions

1. In Supabase Dashboard, go to **Authentication** → **Settings**
2. Look for **"Email domain allowlist"** or **"Allowed email domains"**
3. Make sure it's either:
   - **Empty** (allows all domains), OR
   - **Includes "gmail.com"**

### Step 4: Disable Email Confirmation (Recommended for Development)

1. In Supabase Dashboard, go to **Authentication** → **Settings**
2. Find **"Enable email confirmations"**
3. **Turn it OFF** for development (users can sign up without email verification)
4. You can turn it back ON for production

### Step 5: Check Site URL Configuration

1. In Supabase Dashboard, go to **Authentication** → **URL Configuration**
2. Make sure **Site URL** is set to: `http://localhost:5173`
3. Add **Redirect URLs**:
   - `http://localhost:5173/**`
   - `http://localhost:5173/login`

## Alternative: Test with a Different Email

Try creating a user with a different email format to see if it's specific to Gmail:
- Try: `priya@test.com`
- Try: `test@example.com`

## If Still Not Working

### Check Supabase Service Status
1. Go to: https://status.supabase.com/
2. Check if there are any ongoing issues

### Check Browser Console
1. Open Browser DevTools (F12)
2. Go to Console tab
3. Look for any additional error messages
4. Share those errors for more specific help

## Quick Test

After making the changes above, try this test:

1. **Log out** of your application
2. Go to the **Sign Up** page (not login)
3. Try to sign up with:
   - Email: `test@example.com`
   - Password: `test123456`
   - Role: User
4. If this works, the issue was with the specific email or existing user

## Expected Behavior After Fix

✅ You should be able to create users with any valid email format
✅ Users can log in immediately after creation (if email confirmation is disabled)
✅ No "invalid email" errors

## Need More Help?

If the error persists after trying all the above:
1. Share a screenshot of your Supabase Authentication settings
2. Check if there are any error logs in Supabase Dashboard → Logs
3. Try creating a user directly in Supabase Dashboard to see if it works there
