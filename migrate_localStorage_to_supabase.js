// Run this in browser console to migrate localStorage data to Supabase
// Open browser console (F12) and paste this code

(async function migrateData() {
    // Get data from localStorage
    const localData = localStorage.getItem('pdn_entries');

    if (!localData) {
        console.log('❌ No data found in localStorage');
        return;
    }

    const entries = JSON.parse(localData);
    console.log(`📦 Found ${entries.length} entries in localStorage`);

    // Transform to Supabase format
    const supabaseEntries = entries.map(entry => ({
        id: entry.id,
        financial_year: entry.financialYear,
        quarter: entry.quarter,
        month: entry.month,
        team: entry.team,
        plan: entry.plan,
        actual: entry.actual,
        total_plan: entry.totalPlan,
        total_actual: entry.totalActual,
        gap: entry.gap,
        achieved_percent: entry.achievedPercent,
        created_by: entry.createdBy || 'migrated',
        created_at: entry.createdAt || new Date().toISOString(),
        updated_at: entry.updatedAt || new Date().toISOString()
    }));

    console.log('🔄 Uploading to Supabase...');

    // Upload to Supabase
    const { data, error } = await window.supabase
        .from('pdn_entries')
        .upsert(supabaseEntries, { onConflict: 'id' });

    if (error) {
        console.error('❌ Error uploading:', error);
    } else {
        console.log('✅ Successfully migrated data to Supabase!');
        console.log('🔄 Refresh the page to see your data');
    }
})();
