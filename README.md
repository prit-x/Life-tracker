# 2027 Personal Life Tracker (PWA)

A glassmorphic, mobile + laptop Progressive Web App (PWA) for daily planning, habits, streaks, water/sleep/move/reading tracking, reminders with pop-up notifications, weekly time-blocking, multi-year Life Wheel (2026–2030), AI Command Column, and optional Supabase cloud sync.

## Project Structure

- `index.html` — Complete self-contained glassmorphic app (UI + AI Command Column + Supabase Sync + Gemini API option)
- `manifest.webmanifest` — PWA metadata for installing on Android, iPhone, Windows, and macOS
- `sw.js` — Service Worker for offline support & notification clicks
- `icons/` — App icons (`icon-192.png`, `icon-512.png`, `icon.svg`)
- `supabase/schema.sql` — One-time SQL setup for private cloud sync across phone & laptop
- `vercel.json` — Deployment config for Vercel

## 1. Deploy Free in 2 Minutes (Vercel or GitHub Pages)

### Option A: Vercel (Recommended)
1. Push this folder to a GitHub repository.
2. Go to [vercel.com](https://vercel.com), click **Add New → Project**, and import your repo.
3. Click **Deploy** (no build step required). You will get a permanent HTTPS URL.

### Option B: Netlify Drop
1. Go to [app.netlify.com/drop](https://app.netlify.com/drop).
2. Drag and drop this unzipped folder to get an instant HTTPS URL.

## 2. Install on Mobile & Laptop

- **Android (Chrome):** Open your deployed URL → tap the **Install** button in the header (or browser menu → **Add to Home screen**).
- **iPhone (Safari):** Open your deployed URL → tap **Share** → **Add to Home Screen**.
- **Laptop (Chrome / Edge):** Click the install icon in the address bar (or the **Install** button in the top bar).

## 3. Enable Cross-Device Cloud Sync (Free Supabase)

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor**, paste the contents of `supabase/schema.sql`, and click **Run**.
3. Go to **Project Settings → API** and copy your **Project URL** and **anon public key**.
4. Open your tracker → click **Settings** (sliders icon) → paste your **Supabase URL** and **Anon Key** → Sign Up / Sign In with your email & password.
5. Your data now syncs automatically between your phone and laptop, and you can still download dated `.json` backups anytime.

## 4. Optional: Upgrade the AI Command Column with Gemini API

The AI Command Column works out of the box with a built-in instant smart parser (no API key needed). To upgrade it to full Gemini natural-language understanding:
1. Get a free API key from [Google AI Studio](https://aistudio.google.com/apikey).
2. Open **Settings** in the app and paste your Gemini API key.
3. Now you can write complex multi-step requests like *"I had a busy morning, add 3 study tasks for maths tonight, add a habit for 15 min coding, and remind me at 9pm to pack my bag"*.

## 5. Upgrading Later

Because everything is standard HTML/CSS/JS in `index.html`, you can open the repo anytime, edit or add new cards, push to GitHub, and Vercel automatically updates your phone and laptop app.
