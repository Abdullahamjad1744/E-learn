# EngLearn — Web-Based English Learning Platform

**A digital English learning platform for primary school students in Pakistan.**

> Built during my Bachelor's degree as part of an Entrepreneurship course project.
> The idea: create an interactive, affordable way for Pakistani primary school children
> who have limited English exposure to learn vocabulary, grammar, reading, and spelling
> through structured exercises with instant feedback.

---

## Project Overview

This is a full-stack web application built with:
- **Frontend:** HTML5, CSS3, JavaScript (ES6+)
- **Backend:** PHP 8+
- **Database:** MySQL (with automatic CSV fallback if DB not configured)
- **No external frameworks** — pure PHP and vanilla JS for maximum portability

---

## Folder Structure

```
englearn/
├── index.html              ← Main homepage (student login + exercise menu)
├── dashboard.html          ← Teacher/researcher dashboard with charts
│
├── exercises/
│   ├── vocabulary.html     ← Exercise 1: Word Match (picture → word)
│   ├── grammar.html        ← Exercise 2: Fill the Blank (sentence completion)
│   ├── reading.html        ← Exercise 3: Reading Stories with quiz
│   └── spelling.html       ← Exercise 4: Spell It Right! (picture → type word)
│
├── api/
│   ├── save_results.php    ← POST: saves session data to MySQL + CSV
│   ├── get_results.php     ← GET: retrieves aggregated results for dashboard
│   └── setup_database.sql  ← Run once to create MySQL tables
│
├── assets/
│   └── css/
│       └── main.css        ← All styles (child-friendly, colorful design)
│
└── data/
    └── results.csv         ← Auto-created CSV fallback (no DB needed)
```

---

## How to Run

### Option 1 — VS Code Live Server (quickest, no PHP required)
1. Install the **Live Server** extension in VS Code (by Ritwick Dey)
2. Open the `englearn/` folder in VS Code
3. Right-click `index.html` → **"Open with Live Server"**
4. All 4 exercises + reading stories work immediately
5. ⚠️ The PHP save/load API won't run (exercises still work, data just won't be saved)

### Option 2 — PHP Built-in Server (full stack)
```bash
cd englearn/
php -S localhost:8080
```
Then open: http://localhost:8080

### Option 3 — XAMPP (easiest full PHP on Windows)
1. Download XAMPP from https://www.apachefriends.org
2. Start **Apache** and **MySQL** in XAMPP Control Panel
3. Copy the `englearn/` folder to `C:\xampp\htdocs\`
4. Open phpMyAdmin at http://localhost/phpmyadmin
5. Import `api/setup_database.sql` to create the database
6. Open http://localhost/englearn

---

## Database Configuration

Set these environment variables (or edit `api/save_results.php` directly):

```
DB_HOST = localhost
DB_NAME = englearn_db
DB_USER = root
DB_PASS = (your password)
```

If the database is not configured, the system automatically saves to `data/results.csv` — so no data is lost.

---

## What Each Page Does

### `index.html` — Homepage
- Colorful, child-friendly landing page
- Student enters their name (saved in browser localStorage)
- 4 exercise cards with descriptions and difficulty levels
- "How it works" step-by-step section

### `exercises/vocabulary.html` — Word Match
- A picture (emoji) is shown on screen
- Student clicks the correct English word from 4 options
- Records correct/wrong and reaction time per trial
- 20 questions per session, randomised each time
- Green/red feedback after each answer
- Final score + accuracy shown at end

### `exercises/grammar.html` — Fill the Blank
- An English sentence with one missing word is shown
- Student picks the grammatically correct word from 4 options
- After each answer, an explanation is shown (e.g. "We use 'are' with plural nouns")
- 15 questions, each testing a different grammar rule (articles, verb conjugation, tenses, comparatives)
- Very useful for Pakistani students learning basic English grammar

### `exercises/reading.html` — Reading Stories
- Student picks a story topic (Animals, Pakistan, Food, School, Cricket, Nature)
- A short, culturally relevant story is shown (Pakistani names, places, food)
- Optional reading timer to measure reading speed (WPM)
- After reading, 4 comprehension questions are asked
- Results show comprehension score + WPM

### `exercises/spelling.html` — Spell It Right!
- A picture is shown — student must TYPE the correct English word
- Letter hint system: reveals one letter at a time (but reduces points)
- No hints = 15 points | 1 hint = 10 points | 2 hints = 5 points
- Input is case-insensitive, auto-uppercase display
- 12 words per session

### `dashboard.html` — Progress Dashboard
- Summary cards: total sessions, students, accuracy, questions answered
- Bar chart: average accuracy per exercise type
- Doughnut chart: sessions distribution by exercise type
- Top 10 students leaderboard by total score
- Recent sessions table (paginated, 15 per page)
- Filter by time period (7/30/90/365 days) and student name
- Export all data as CSV

### `api/save_results.php` — Backend Save Endpoint
- Accepts POST request with JSON body
- Saves session summary to `exercise_results` table in MySQL
- Saves individual trial data to `exercise_trials` table
- Falls back to CSV if database not available
- Returns JSON response with save status

### `api/get_results.php` — Backend Read Endpoint
- Accepts GET request with optional `?days=30&student=Ali` filters
- Returns summary aggregates, recent sessions, and top students
- Falls back to CSV data if database not available
- Returns hardcoded demo data if no data exists at all

---

## Technologies Used

| Technology | Purpose |
|---|---|
| HTML5 | Page structure and semantic markup |
| CSS3 | Styling, animations, responsive layout |
| JavaScript (ES6+) | Exercise logic, timers, score tracking, API calls |
| PHP 8 | Backend API for saving and retrieving results |
| MySQL | Persistent data storage for exercise sessions and trials |
| Chart.js | Dashboard bar and doughnut charts |
| Google Fonts (Baloo 2, Nunito) | Child-friendly typography |
| localStorage | Saving student name between page visits |
| CSV | Fallback data storage when DB not available |

---

## Design Decisions

- **No framework dependency:** Pure PHP + vanilla JS means the project runs on any basic shared hosting (common in Pakistan)
- **Graceful degradation:** CSV fallback means exercises are never blocked by DB downtime
- **Cultural relevance:** Stories use Pakistani names (Ali, Sara, Fatima, Ahmad), places (Punjab, Lahore, Islamabad), and food (roti, daal, achar)
- **Child-friendly UI:** Large fonts, bright colors, emoji, immediate feedback, and short sessions (12–20 questions)
- **Reaction time tracking:** All exercises track millisecond-level response times, useful for cognitive load research

---

*Abdullah Abbasi · Web & Data Science*
