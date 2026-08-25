$html = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>VOYX - Performance Dashboard</title>
  
  <!-- Google Fonts: Plus Jakarta Sans -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  
  <!-- FontAwesome Icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
  
  <!-- Chart.js -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
  
  <!-- Supabase JS Client -->
  <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.39.8/dist/umd/supabase.min.js"></script>
  
  <!-- Custom Styles -->
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <div class="dashboard-wrapper">
    <!-- Top Header -->
    <header class="top-header">
      <div class="brand-container">
        <div class="brand-logo">
          <span class="logo-voy">VOY</span><span class="logo-x">X</span>
        </div>
      </div>

      <div class="header-actions">
        <!-- Date Selector Badge / Picker -->
        <div class="date-selector-wrapper">
          <label for="dateInput" class="date-display-btn" id="datePickerBtn" title="Click to change date">
            <i class="fa-regular fa-calendar"></i>
            <span id="currentDateDisplay">30 Jun 2026</span>
            <i class="fa-solid fa-chevron-down date-arrow"></i>
          </label>
          <input type="date" id="dateInput" class="hidden-date-input" value="2026-06-30" />
        </div>

        <!-- Navigation Action Buttons -->
        <nav class="nav-actions">
          <button class="nav-btn active" id="dashboardTabBtn">
            <i class="fa-solid fa-table-cells-large"></i>
            <span>Dashboard</span>
          </button>
          <button class="nav-btn" id="walletTabBtn">
            <i class="fa-solid fa-wallet"></i>
            <span>Wallet Summary</span>
          </button>
          <button class="action-btn download-btn" id="downloadCsvBtn" title="Download Report as CSV">
            <i class="fa-solid fa-download"></i>
            <span>Download CSV</span>
          </button>
        </nav>

        <!-- User Profile / Admin -->
        <div class="user-profile">
          <div class="profile-info">
            <span class="profile-name">Voyx Admin</span>
            <a href="javascript:void(0)" class="logout-link" id="logoutBtn">Logout</a>
          </div>
        </div>
      </div>
    </header>

    <!-- Main Content Container -->
    <main class="main-content">
      <!-- Sync notification banner -->
      <div id="syncBanner" class="sync-banner hidden">
        <i class="fa-solid fa-arrows-rotate fa-spin"></i>
        <span>Syncing live Supabase data...</span>
      </div>

      <!-- KPI Performance Cards (Row 1) -->
      <section class="kpi-grid">
        <!-- Card 1: Today Performance (Dark Card) -->
        <div class="kpi-card card-dark">
          <div class="kpi-header">
            <span class="kpi-title">TODAY PERFORMANCE</span>
          </div>
          <div class="kpi-body">
            <div class="kpi-value-row">
              <span class="kpi-big-num orange-highlight" id="todayOrders">21</span>
              <span class="kpi-unit">Orders</span>
            </div>
            <div class="kpi-sub-value" id="todayRevenue">
              <span class="currency-symbol">₹</span>16.76K <span class="sub-label">Revenue</span>
            </div>
          </div>
        </div>

        <!-- Card 2: Selected Month MTD (Light Card) -->
        <div class="kpi-card card-light">
          <div class="kpi-icon-header">
            <div class="icon-bubble orange-bg">
              <i class="fa-solid fa-fire"></i>
            </div>
          </div>
          <div class="kpi-title" id="mtdLabel">JUNE MTD</div>
          <div class="kpi-body">
            <div class="kpi-value-row">
              <span class="kpi-big-num dark-num" id="mtdOrders">1024</span>
            </div>
            <div class="kpi-sub-value dark-sub" id="mtdRevenue">
              <span class="currency-symbol">₹</span>907.51K <span class="sub-label">Revenue</span>
            </div>
          </div>
        </div>

        <!-- Card 3: Prev Month Same Day (Light Card) -->
        <div class="kpi-card card-light">
          <div class="kpi-icon-header">
            <div class="icon-bubble gray-bg">
              <i class="fa-solid fa-rotate-left"></i>
            </div>
          </div>
          <div class="kpi-title">PREV MONTH (SAME DAY)</div>
          <div class="kpi-body">
            <div class="kpi-value-row">
              <span class="kpi-big-num dark-num" id="prevSameDayOrders">921</span>
            </div>
            <div class="kpi-sub-value dark-sub" id="prevSameDayRevenue">
              <span class="currency-symbol">₹</span>777.31K <span class="sub-label">Revenue</span>
            </div>
          </div>
        </div>

        <!-- Card 4: Prev Month Full (Light Card) -->
        <div class="kpi-card card-light">
          <div class="kpi-icon-header">
            <div class="icon-bubble gray-bg">
              <i class="fa-regular fa-calendar-days"></i>
            </div>
          </div>
          <div class="kpi-title">PREV MONTH</div>
          <div class="kpi-body">
            <div class="kpi-value-row">
              <span class="kpi-big-num dark-num" id="prevMonthOrders">964</span>
            </div>
            <div class="kpi-sub-value dark-sub" id="prevMonthRevenue">
              <span class="currency-symbol">₹</span>818.90K <span class="sub-label">Revenue</span>
            </div>
          </div>
        </div>
      </section>

      <!-- Middle Section: Leaderboard + Top Destinations (Row 2) -->
      <section class="middle-section">
        <!-- Daily Leaderboard Table Panel -->
        <div class="leaderboard-panel card-light">
          <div class="panel-header">
            <div class="panel-title">
              <i class="fa-solid fa-chart-simple title-icon"></i>
              <h2>DAILY LEADERBOARD</h2>
            </div>
            <div class="panel-meta">
              <span class="live-indicator"><span class="pulse-dot"></span> Realtime</span>
            </div>
          </div>

          <div class="table-responsive">
            <table class="leaderboard-table">
              <thead>
                <tr>
                  <th class="th-rank">#</th>
                  <th class="th-rep">SALES_R</th>
                  <th class="th-day">#DAY</th>
                  <th class="th-mtd">#MTD</th>
                  <th class="th-mtdrev">MTD REV</th>
                  <th class="th-arpu">ARPU</th>
                  <th class="th-target">TARGET</th>
                  <th class="th-prev">#PV_MONTH</th>
                </tr>
              </thead>
              <tbody id="leaderboardTableBody">
                <!-- Dynamically populated via app.js -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- Top Destinations Panel (Dark Card) -->
        <div class="destinations-panel card-dark">
          <div class="panel-header dark-header">
            <div class="panel-title">
              <i class="fa-solid fa-earth-americas title-icon"></i>
              <h2>TOP DESTINATIONS</h2>
            </div>
          </div>

          <div class="destinations-list" id="destinationsList">
            <!-- Dynamically populated via app.js -->
          </div>
        </div>
      </section>

      <!-- Bottom Section: Analytical Charts (Row 3) -->
      <section class="charts-section">
        <!-- Chart 1: Daily Summary -->
        <div class="chart-card card-light">
          <div class="panel-header">
            <div class="panel-title">
              <i class="fa-solid fa-chart-line title-icon"></i>
              <h2>DAILY SUMMARY</h2>
            </div>
          </div>
          <div class="chart-wrapper">
            <canvas id="dailySummaryChart"></canvas>
          </div>
        </div>

        <!-- Chart 2: Monthly Summary -->
        <div class="chart-card card-light">
          <div class="panel-header">
            <div class="panel-title">
              <i class="fa-solid fa-arrow-trend-up title-icon"></i>
              <h2>MONTHLY SUMMARY</h2>
            </div>
          </div>
          <div class="chart-wrapper">
            <canvas id="monthlySummaryChart"></canvas>
          </div>
        </div>
      </section>
    </main>

    <!-- Wallet Summary Modal -->
    <div id="walletModal" class="modal-overlay hidden">
      <div class="modal-card">
        <div class="modal-header">
          <div class="modal-title">
            <i class="fa-solid fa-wallet"></i>
            <h3>Wallet & Payout Summary</h3>
          </div>
          <button class="modal-close-btn" id="closeWalletModal">&times;</button>
        </div>
        <div class="modal-body">
          <div class="wallet-balance-card">
            <span class="wb-label">Total Commission & Revenue Balance</span>
            <div class="wb-amount">₹<span id="walletTotalBalance">1,48,250.00</span></div>
            <div class="wb-badges">
              <span class="badge green-badge"><i class="fa-solid fa-arrow-up"></i> +14.8% this month</span>
              <span class="badge blue-badge">Auto-payout active</span>
            </div>
          </div>
          <div class="wallet-history-title">Recent Wallet Transactions</div>
          <div class="wallet-history-list" id="walletHistoryList">
            <!-- Populated dynamically -->
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- JavaScript Modules -->
  <script src="supabase.js"></script>
  <script src="app.js"></script>
</body>
</html>
'@

[System.IO.File]::WriteAllText("C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard\index.html", $html, [System.Text.Encoding]::UTF8)
Write-Output "index.html written successfully!"
