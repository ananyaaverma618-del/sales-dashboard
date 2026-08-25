# Voyx Performance Dashboard - Frontend Complete Walkthrough

The complete, pixel-perfect frontend dashboard matching your reference screenshot has been developed and configured in your scratch workspace.

**Project Location**: [`voyx-dashboard/`](file:///C:/Users/ANANYA/.gemini/antigravity/scratch/voyx-dashboard)

---

## What Has Been Built

### 1. Header & Navigation (`index.html`)
- **Voyx Brand Identity**: Styled with the orange Voyx theme.
- **Dynamic Date Switcher**: Clickable date badge displaying e.g. `30 Jun 2026` connected to a hidden date input to change the dashboard view to any date.
- **Action Buttons**:
  - `Dashboard` (active orange pill button).
  - `Wallet Summary` (opens animated settlement modal).
  - `Download CSV` (exports the current view to CSV).
  - `Voyx Admin` profile dropdown with logout confirmation.

### 2. Top KPI Metric Cards
- **Card 1 (Dark Onyx Theme)**: `TODAY PERFORMANCE` with orange highlighted order count (`21 Orders`) and revenue (`₹16.76K Revenue`).
- **Card 2 (Light Card with Flame Icon)**: `JUNE MTD` (or active month MTD) showing total monthly orders (`1024`) and revenue (`₹907.51K Revenue`).
- **Card 3 (Light Card with Clock Icon)**: `PREV MONTH (SAME DAY)` showing orders (`921`) and revenue (`₹777.31K Revenue`).
- **Card 4 (Light Card with Calendar Icon)**: `PREV MONTH` showing full previous month orders (`964`) and revenue (`₹818.90K Revenue`).

### 3. Daily Leaderboard Table
- Ranked table for sales representatives (**Faizan, Talha, Nidhi, Bhageshri, Sanika, Prabhat, Farooq**).
- Columns:
  - `#` Rank
  - `SALES_R` Representative Name
  - `#DAY` Today's orders count and revenue (`7` / `₹4.7k`)
  - `#MTD` Month-to-date order volume (`240`)
  - `MTD REV` Month-to-date revenue (`₹223.8K`)
  - `ARPU` Average Revenue Per Unit (`₹932`)
  - `TARGET` Progress bar with attainment percentage and goal (`120% / 200`)
  - `#PV_MONTH` Previous month order count (`3`)

### 4. Top Destinations Panel (Dark Card)
- Dark-themed ranking list matching the design:
  - **Japan**: 17
  - **United Kingdom**: 17
  - **Orange World**: 13
  - **China, Hong Kong, Macau**: 12
  - **Europe (47)**: 12
  - **United States**: 12
  - **Sri Lanka**: 11

### 5. Interactive Charts (Chart.js)
- **Daily Summary**: Day-by-day order line chart with orange markers and interactive tooltips.
- **Monthly Summary**: Smooth cumulative growth curve across months with interactive tooltips.

### 6. Wallet Summary Modal
- Displays current wallet commission balance, payout status badges, and transaction history.

### 7. One-Click CSV Export
- Generates a full `.csv` report file with executive KPIs, sales reps leaderboard, and destination stats.

### 8. Live Supabase Backend Integration (`supabase.js`)
- Configured with project ID `ozrdioqwwxdfammkcbhx` and anon key.
- Dynamic data aggregation engine pulls from `orders` and `users` tables.

---

## How to Run in VS Code

### Step 1: Open the Project in VS Code
1. Open **VS Code**.
2. Go to **File > Open Folder...**
3. Select `C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard`.

### Step 2: Launch the App
- **With VS Code Live Server Extension**:
  Right-click [`index.html`](file:///C:/Users/ANANYA/.gemini/antigravity/scratch/voyx-dashboard/index.html) and choose **Open with Live Server**.
- **Or via Terminal**:
  ```bash
  python -m http.server 3000
  ```
  Open `http://localhost:3000` in your browser.
