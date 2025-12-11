-- Create pdn_entries table
CREATE TABLE IF NOT EXISTS public.pdn_entries (
    id TEXT PRIMARY KEY,
    financial_year TEXT NOT NULL,
    quarter TEXT NOT NULL,
    month TEXT NOT NULL,
    team TEXT NOT NULL,
    plan NUMERIC,
    actual NUMERIC,
    total_plan NUMERIC,
    total_actual NUMERIC,
    gap NUMERIC,
    achieved_percent NUMERIC,
    created_by TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE public.pdn_entries ENABLE ROW LEVEL SECURITY;

-- Policy: Allow authenticated users to view all entries
CREATE POLICY "Authenticated users can view PDN entries"
ON public.pdn_entries FOR SELECT
TO authenticated
USING (true);

-- Policy: Allow authenticated users to insert entries
CREATE POLICY "Authenticated users can insert PDN entries"
ON public.pdn_entries FOR INSERT
TO authenticated
WITH CHECK (auth.uid()::text = created_by);

-- Policy: Allow authenticated users to update their own entries
-- (Or allow all authenticated users to update any entry - adjust as needed)
CREATE POLICY "Authenticated users can update PDN entries"
ON public.pdn_entries FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

-- Policy: Allow admins and managers to delete entries
CREATE POLICY "Admins and Managers can delete PDN entries"
ON public.pdn_entries FOR DELETE
TO authenticated
USING (
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'admin' OR
    (auth.jwt() -> 'user_metadata' ->> 'role') = 'manager'
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_pdn_entries_financial_year ON public.pdn_entries(financial_year);
CREATE INDEX IF NOT EXISTS idx_pdn_entries_team ON public.pdn_entries(team);
CREATE INDEX IF NOT EXISTS idx_pdn_entries_created_by ON public.pdn_entries(created_by);
