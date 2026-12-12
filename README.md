# Social Phishing Awareness Lab (SPAL)

A defensive personal cybersecurity learning lab for Facebook, Instagram and X.

## Safety rules
- Fictional, clearly labelled scenarios only.
- Never collect passwords, OTPs, recovery codes, cookies, session tokens or real platform credentials.
- No real-platform login clones, credential capture, unsolicited messaging or account access.
- Record only safe learning actions and quiz progress.
- Use with consenting participants only.

## Stack
React, TypeScript, Vite, Supabase (dedicated SPAL project), and an installable PWA for Android.

## Local setup
```bash
npm install
cp .env.example .env.local
npm run dev
```
The frontend is configured for the dedicated SPAL Supabase project. Its browser key is a publishable key; never expose a service-role key. Never expose a service-role key in the browser.

## Android
Deploy over HTTPS, open the site in Chrome on Android, then select Install app / Add to Home screen.

## Database
The initial schema and activity indexes are applied to the dedicated SPAL Supabase project. All exposed tables have RLS enabled.
