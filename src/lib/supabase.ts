import { createClient } from '@supabase/supabase-js';

// The publishable key is designed for browser use. RLS protects user data.
// Never place a service_role or secret key in this file.
const url=(import.meta.env.VITE_SUPABASE_URL as string|undefined)||'https://taisdsabuveziaevrdaw.supabase.co';
const key=(import.meta.env.VITE_SUPABASE_ANON_KEY as string|undefined)||'sb_publishable_7W9CZqUBCinqsc2Q6l5WBg_FVsRikH-';
export const supabase=createClient(url,key);
export const demoMode=false;
