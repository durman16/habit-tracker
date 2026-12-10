# Çetele – Habit Tracker

A simple, mobile-friendly habit tracker. Each person signs up with an email and password and tracks their own daily, weekly and monthly goals. Month-end and year-end reports are built in. The interface is available in English and Turkish.

## Features

- Daily goals (done / not done, or a count such as 33 per day)
- Weekly goals ("3 times a week") and monthly goals ("4 times a month")
- Monthly grid view to check off any day
- Month-end and year-end reports with scores, streaks and a yearly chart
- Copy a report as plain text
- Optional link per goal (for example shared Quran, Jawshan and dhikr pages on herkul.org)
- Private accounts: Row Level Security makes every user see only their own data
- English / Turkish language switch

## Tech

Static site (`index.html`, no build step) plus [Supabase](https://supabase.com) for authentication and the Postgres database.

## Setup

1. Create a free project at supabase.com.
2. Open the SQL Editor, paste the contents of `schema.sql` and run it.
3. Open Project Settings > API, copy the Project URL and the `anon` public key into `config.js`. Never use the `service_role` key.
4. Under Authentication > Providers > Email, decide whether email confirmation is required. Under Authentication > URL Configuration, set the Site URL to your published address.
5. Publish the site. With GitHub Pages: Settings > Pages > Deploy from branch > `main` / root.

To try it locally, open `index.html` in a browser after filling in `config.js`.

## Roadmap

- Password reset
- Data export
