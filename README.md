# Arafat Zone সেটআপ (মোবাইলে Chrome-এর "Desktop site" চালু রাখলে সহজ হবে)

## ১. Supabase
1. supabase.com → Sign in → New project
2. SQL Editor → setup.sql-এর সব লেখা পেস্ট করুন → আপনার Gmail বসান → Run
3. Authentication → Users → Add user → Create new user: ওই Gmail + নতুন পাসওয়ার্ড, "Auto Confirm User" চালু
4. Authentication → Sign In / Providers → "Allow new users to sign up" বন্ধ করুন
5. Project Settings থেকে Project URL এবং anon/publishable key কপি করে config.js-এ বসান

## ২. GitHub
1. New repository → নাম: arafat-zone → Public → Create
2. "uploading an existing file" → zip খুলে সব ফাইল আপলোড → Commit
3. Settings → Pages → Deploy from a branch → main, / (root) → Save

## ৩. ব্যবহার
- সাইট: https://আপনার-ইউজারনেম.github.io/arafat-zone/
- অ্যাডমিন: একই লিঙ্কের শেষে admin.html
