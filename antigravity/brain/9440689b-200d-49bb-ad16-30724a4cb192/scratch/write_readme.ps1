$readme = @'
# VOYX Performance Dashboard (Frontend)

A complete, pixel-perfect, responsive sales & performance dashboard for **Voyx**, fully integrated with **Supabase** (`ozrdioqwwxdfammkcbhx`).

---

## Features

- **Top Performance KPI Cards**:
  - Dark Onyx **Today Performance** card (`21 Orders`, `₹16.76K Revenue`)
  - Light **Month MTD** card (`1024 Orders`, `₹907.51K Revenue`)
  - Light **Prev Month (Same Day)** card (`921 Orders`, `₹777.31K Revenue`)
  - Light **Prev Month** card (`964 Orders`, `₹818.90K Revenue`)
- **Daily Leaderboard Table**:
  - Real-time ranking of sales reps (Faizan, Talha, Nidhi, Bhageshri, Sanika, Prabhat, Farooq)
  - Columns: `#`, `SALES_R`, `#DAY`, `#MTD`, `MTD REV`, `ARPU`, `TARGET` (with progress bars), and `#PV_MONTH`
- **Top Destinations Panel**:
  - Dark-themed ranking list for top country packages (Japan, United Kingdom, Orange World, China/HK/Macau, Europe, United States, Sri Lanka)
- **Analytical Chart Visualizations**:
  - **Daily Summary**: Day-by-day order line chart with orange markers
  - **Monthly Summary**: Cumulative growth curve across all available months
- **Interactive Date Filter**: Switch to any date (e.g., 30 Jun 2026, 31 May 2026, or current date) to recalculate all stats instantly.
- **Wallet Summary Modal**: Displays wallet commission balances and recent transaction settlements.
- **One-Click CSV Export**: Downloads detailed executive reports including KPIs, leaderboard, and destination breakdowns.
- **Supabase Backend Connection**: Connected to `orders` and `users` tables with real-time capability.

---

## How to Run in VS Code

### Option 1: Using VS Code "Live Server" Extension (Recommended)
1. Open **VS Code**.
2. Click **File > Open Folder...** and select the `voyx-dashboard` folder (`C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard`).
3. Right-click `index.html` in the file explorer.
4. Click **"Open with Live Server"**.
5. Your default browser will open at `http://127.0.0.1:5500`.

### Option 2: Using Python Local Server
Open your terminal in the `voyx-dashboard` folder and run:
```bash
python -m http.server 3000
```
Then open [http://localhost:3000](http://localhost:3000) in your browser.

---

## File Structure

```
voyx-dashboard/
├── index.html       # Main dashboard layout and modal structure
├── styles.css       # Custom styles, dark/light cards, responsive theme
├── supabase.js      # Supabase client integration & data aggregation engine
├── app.js           # Chart.js visualizations, controller & event handlers
└── README.md        # Documentation and setup instructions
```

---

## Supabase Configuration

The application is pre-configured with:
- **Supabase Project URL**: `https://ozrdioqwwxdfammkcbhx.supabase.co`
- **Anon Key**: Configured in `supabase.js`
'@

[System.IO.File]::WriteAllText("C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard\README.md", $readme, [System.Text.Encoding]::UTF8)
Write-Output "README.md written successfully!"
