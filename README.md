# Social Phishing Awareness Lab (SPAL)

A defensive personal cybersecurity learning lab for Facebook, Instagram and X.

## Safety rules
- Fictional, clearly labelled scenarios only.
- Never collect passwords, OTPs, recovery codes, cookies, session tokens or real platform credentials.
- No real-platform login clones, credential capture, unsolicited messaging or account access.
- Record only safe learning actions and quiz progress.
- Use with consenting participants only.

## Stack
React, TypeScript, Vite, Supabase (optional until a dedicated project is connected), and an installable PWA for Android.

## Local setup
```bash
npm install
cp .env.example .env.local
npm run dev
```
The frontend runs in local demo mode without Supabase settings. Set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY to connect a dedicated SPAL project. Never expose a service-role key in the browser.

## Android
Deploy over HTTPS, open the site in Chrome on Android, then select Install app / Add to Home screen.

## Database
Apply `supabase/migrations/001_initial_schema.sql` to the dedicated SPAL Supabase project after it is created. All exposed tables have RLS enabled.
