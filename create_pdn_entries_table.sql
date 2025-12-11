-- Create pdn_entries table
CREATE TABLE public.pdn_entries (
    id TEXT PRIMARY KEY,
    financial_year TEXT NOT NULL,
    quarter TEXT NOT NULL,
    month TEXT NOT NULL,
    team TEXT NOT NULL,
    plan DECIMAL,
    actual DECIMAL,
    total_plan DECIMAL,
    total_actual DECIMAL,
    gap DECIMAL,
    achieved_percent DECIMAL,
    created_by TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE public.pdn_entries ENABLE ROW LEVEL SECURITY;

-- Allow authenticated users to read all entries
CREATE POLICY "Allow authenticated users to read pdn_entries"
ON public.pdn_entries FOR SELECT
TO authenticated
USING (true);

-- Allow authenticated users to insert entries
CREATE POLICY "Allow authenticated users to insert pdn_entries"
ON public.pdn_entries FOR INSERT
TO authenticated
WITH CHECK (true);

-- Allow authenticated users to update entries
CREATE POLICY "Allow authenticated users to update pdn_entries"
ON public.pdn_entries FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

-- Allow authenticated users to delete entries
CREATE POLICY "Allow authenticated users to delete pdn_entries"
ON public.pdn_entries FOR DELETE
TO authenticated
USING (true);
