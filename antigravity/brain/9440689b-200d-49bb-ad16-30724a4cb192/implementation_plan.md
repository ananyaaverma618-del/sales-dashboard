# Voyx Performance Dashboard - Frontend Implementation Plan

Build a complete, pixel-perfect, fully-functioning frontend dashboard application for **Voyx** matching the provided design and connected to the user's Supabase backend (`ozrdioqwwxdfammkcbhx`).

## Overview & Architecture

The application will be created in `C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard`. It is designed to work immediately in VS Code (with Live Server or Python HTTP server), requiring zero complex build steps while offering high-performance, modern interactivity, Chart.js visualizations, and live Supabase data syncing.

```mermaid
graph TD
    A[index.html - Voyx Dashboard UI] --> B[app.js - State & Controller]
    B --> C[supabase.js - Data Layer & REST Client]
    C --> D[(Supabase Backend: orders & users tables)]
    B --> E[Chart.js - Daily & Monthly Growth Charts]
    B --> F[CSV Exporter - Export Reports]
    B --> G[Wallet Summary Modal]
    A --> H[styles.css - Responsive Voyx Theme & Dark Cards]
```

---

## Key Features & UI Components

1. **Header & Navigation Bar**:
   - **Logo**: Voyx brand mark with vibrant orange accent.
   - **Interactive Date Picker**: Choose any date (e.g. `30 Jun 2026`, `31 May 2026`, or real-time today) with automatic recalculation across all cards, tables, and charts.
   - **Action Bar**:
     - `Dashboard` tab (active orange pill).
     - `Wallet Summary` tab (opens interactive wallet modal with transactions).
     - `Download CSV` button (exports full leaderboard & orders data).
     - `Voyx Admin` profile dropdown with logout confirmation.

2. **Top KPI Performance Cards**:
   - **Card 1 (Dark Onyx Theme)**: `TODAY PERFORMANCE` - Big bold orders count (`21 Orders`) and revenue (`₹16.76K Revenue`).
   - **Card 2 (Light Theme with Fire Icon)**: `[MONTH] MTD` - Total month-to-date orders (`1024`) and revenue (`₹907.51K Revenue`).
   - **Card 3 (Light Theme with Clock Icon)**: `PREV MONTH (SAME DAY)` - Orders (`921`) and revenue (`₹777.31K Revenue`).
   - **Card 4 (Light Theme with Calendar Icon)**: `PREV MONTH` - Full previous month orders (`964`) and revenue (`₹818.90K Revenue`).

3. **Daily Leaderboard Table**:
   - Real-time ranking of sales representatives (Faizan, Talha, Nidhi, Bhageshri, Sanika, Prabhat, Farooq, etc.).
   - Columns:
     - `#` Rank
     - `SALES_R` Representative Name
     - `#DAY` Daily orders count & revenue (`7 \n ₹4.7k`)
     - `#MTD` Month-to-date order volume (`240`)
     - `MTD REV` Month-to-date revenue (`₹223.8K`)
     - `ARPU` Average Revenue Per Unit (`₹932`)
     - `TARGET` Progress bar with target attainment percentage & target goal (`120% / 200`)
     - `#PV_MONTH` Previous month count (`3`)

4. **Top Destinations Card**:
   - Dark onyx panel on the right matching the design.
   - Live country/destination rankings (Japan: 17, United Kingdom: 17, Orange World: 13, China, Hong Kong, Macau: 12, Europe: 12, United States: 12, Sri Lanka: 11, etc.).

5. **Analytical Visualizations (Charts)**:
   - **Daily Summary Chart**: Line graph showing daily sales/orders distribution across all days of the selected month (01 to 30/31) with orange markers and interactive tooltips.
   - **Monthly Summary Chart**: Smooth cumulative monthly growth curve across all available months (Nov 25, Dec 25, Jan 26, Feb 26, Mar 26, Apr 26, May 26, Jun 26) with hover values.

6. **Supabase & Postman Integration**:
   - Integrated with project ID `ozrdioqwwxdfammkcbhx` and anon key.
   - Queries `orders` and `users` tables live.
   - Dynamic aggregation engine computes MTD, Previous Month, Daily Rep performance, ARPU, and Targets directly from database records.
   - Seamless fallback / mock generator if future dates or unpopulated tables are selected.

---

## User Review Required

> [!NOTE]
> The project will be saved to `C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard`. You can open this directory directly in VS Code by opening the folder or using the Live Server extension.

---

## Proposed Changes

### Project Files in `C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard`

#### [NEW] `index.html`
- Main structure with semantic HTML5, Google Fonts (Plus Jakarta Sans / Inter), FontAwesome / Lucide icons, Chart.js, and Supabase client CDN.
- Responsive layout grid for desktop, tablet, and mobile.

#### [NEW] `styles.css`
- Custom CSS matching exact Voyx design specifications:
  - Dark onyx cards (`#18181b`, `#27272a`)
  - Crisp light KPI cards with soft borders and hover elevations
  - Orange brand colors (`#ea580c`, `#f97316`)
  - Progress bar styling with dynamic color indicators (>100% orange/green, >80% orange, <50% amber)
  - Leaderboard table styling with formatted cells

#### [NEW] `supabase.js`
- Supabase REST client configuration using the provided URL and anon key.
- Data fetching methods: `fetchOrders()`, `fetchUsers()`, `fetchLeaderboard()`, `fetchDestinations()`.
- Real-time event listener setup for live updates.

#### [NEW] `app.js`
- Core application logic:
  - Date state management & change handlers
  - Metric aggregations (Today, MTD, Prev Month Same Day, Prev Month Full)
  - Sales rep calculations (Orders, Revenue, ARPU, % Target)
  - Destination counter & sorter
  - Chart.js daily line chart and cumulative monthly line chart rendering & updates
  - CSV export utility
  - Wallet modal toggle & transaction viewer

#### [NEW] `README.md`
- Instructions for VS Code setup, Live Server usage, Python local server command, and customisation guide.

---

## Verification Plan

### Automated / Browser Verification
1. Launch local Python HTTP server on port 3000 / 8080.
2. Verify all API queries to Supabase `ozrdioqwwxdfammkcbhx` return valid data.
3. Test date switcher, leaderboard sorting, target calculations, ARPU values, and charts.
4. Verify CSV export generates a valid `.csv` file with correct columns.
