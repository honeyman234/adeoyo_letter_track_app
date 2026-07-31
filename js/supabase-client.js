/* LetterTrack Supabase connection
   This file uses only the public project URL and publishable key.
   Never place service_role keys, database passwords, JWT secrets, or connection strings here. */
window.LETTERTRACK_SUPABASE_URL = "https://opvzhgvldjaqhklddryl.supabase.co";
window.LETTERTRACK_SUPABASE_KEY = "sb_publishable_3jXN08StBerYbBetWazVZA_QkXQ5Atc";
window.sb = supabase.createClient(window.LETTERTRACK_SUPABASE_URL, window.LETTERTRACK_SUPABASE_KEY);
