$css = @'
/* ==========================================================================
   VOYX PERFORMANCE DASHBOARD - DESIGN SYSTEM & STYLES
   ========================================================================== */

:root {
  --primary-orange: #e15217;
  --primary-orange-hover: #c9430e;
  --primary-orange-light: #fff4ed;
  --accent-orange: #ff6a3d;
  
  --dark-card-bg: #18191d;
  --dark-card-surface: #22242a;
  --dark-text-muted: #94a3b8;
  --dark-border: #2e323b;
  
  --light-card-bg: #ffffff;
  --light-border: #e8ecf2;
  --light-border-subtle: #f1f5f9;
  
  --bg-main: #f4f6fa;
  --text-main: #1e293b;
  --text-muted: #64748b;
  --text-light: #94a3b8;
  
  --font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  --radius-sm: 8px;
  --radius-md: 14px;
  --radius-lg: 18px;
  --radius-pill: 9999px;
  
  --shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.04), 0 1px 2px rgba(0, 0, 0, 0.02);
  --shadow-md: 0 4px 12px rgba(0, 0, 0, 0.05);
  --shadow-lg: 0 10px 25px -5px rgba(0, 0, 0, 0.08);
  --shadow-orange: 0 4px 14px rgba(225, 82, 23, 0.3);
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: var(--font-family);
  background-color: var(--bg-main);
  color: var(--text-main);
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  line-height: 1.5;
  min-height: 100vh;
}

/* ==========================================================================
   LAYOUT STRUCTURE
   ========================================================================== */

.dashboard-wrapper {
  max-width: 1440px;
  margin: 0 auto;
  padding: 20px 28px 40px;
}

/* Top Header */
.top-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 0 24px;
  flex-wrap: wrap;
  gap: 16px;
}

.brand-container {
  display: flex;
  align-items: center;
}

.brand-logo {
  font-size: 26px;
  font-weight: 800;
  letter-spacing: -0.5px;
  color: #1e293b;
  display: flex;
  align-items: center;
}

.logo-voy {
  color: #e15217;
  font-weight: 800;
  letter-spacing: -0.5px;
}

.logo-x {
  color: #ea580c;
  font-weight: 900;
}

.brand-dot {
  width: 6px;
  height: 6px;
  background-color: var(--primary-orange);
  border-radius: 50%;
  margin-left: 3px;
  margin-top: 8px;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 14px;
  flex-wrap: wrap;
}

/* Date Selector Button */
.date-selector-wrapper {
  position: relative;
}

.date-display-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background-color: #ffffff;
  border: 1px solid var(--light-border);
  padding: 8px 16px;
  border-radius: var(--radius-pill);
  font-size: 13px;
  font-weight: 600;
  color: #334155;
  cursor: pointer;
  box-shadow: var(--shadow-sm);
  transition: all 0.2s ease;
}

.date-display-btn:hover {
  border-color: #cbd5e1;
  background-color: #f8fafc;
}

.date-display-btn i {
  color: #94a3b8;
  font-size: 13px;
}

.date-arrow {
  font-size: 10px;
  color: #94a3b8;
  margin-left: 2px;
}

.hidden-date-input {
  position: absolute;
  opacity: 0;
  pointer-events: none;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

/* Navigation Action Buttons */
.nav-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.nav-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 18px;
  border-radius: var(--radius-pill);
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  border: 1px solid var(--light-border);
  background-color: #ffffff;
  color: #475569;
  box-shadow: var(--shadow-sm);
  transition: all 0.2s ease;
}

.nav-btn:hover {
  background-color: #f8fafc;
  color: #1e293b;
}

.nav-btn.active {
  background-color: var(--primary-orange);
  border-color: var(--primary-orange);
  color: #ffffff;
  box-shadow: var(--shadow-orange);
}

.action-btn.download-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 18px;
  border-radius: var(--radius-pill);
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  background-color: #1e293b;
  border: 1px solid #1e293b;
  color: #ffffff;
  box-shadow: var(--shadow-sm);
  transition: all 0.2s ease;
}

.action-btn.download-btn:hover {
  background-color: #0f172a;
}

/* User Profile */
.user-profile {
  display: flex;
  align-items: center;
  padding-left: 8px;
}

.profile-info {
  display: flex;
  flex-direction: column;
}

.profile-name {
  font-size: 13px;
  font-weight: 600;
  color: #1e293b;
  line-height: 1.2;
}

.logout-link {
  font-size: 11px;
  color: #3b82f6;
  text-decoration: none;
  font-weight: 500;
}

.logout-link:hover {
  text-decoration: underline;
}

/* Sync Banner */
.sync-banner {
  display: flex;
  align-items: center;
  gap: 8px;
  background-color: var(--primary-orange-light);
  color: var(--primary-orange);
  padding: 8px 16px;
  border-radius: var(--radius-sm);
  font-size: 12px;
  font-weight: 600;
  margin-bottom: 16px;
  border: 1px solid rgba(225, 82, 23, 0.2);
}

.sync-banner.hidden {
  display: none;
}

/* ==========================================================================
   CARD STYLES & KPI GRID
   ========================================================================== */

.kpi-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 20px;
}

/* Dark Card (Onyx Theme) */
.card-dark {
  background-color: var(--dark-card-bg);
  border-radius: var(--radius-md);
  padding: 20px 22px;
  color: #ffffff;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  border: 1px solid var(--dark-border);
  transition: transform 0.2s ease;
}

.card-dark:hover {
  transform: translateY(-2px);
}

.card-dark .kpi-title {
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 0.6px;
  color: #94a3b8;
  margin-bottom: 14px;
}

.card-dark .kpi-big-num {
  font-size: 34px;
  font-weight: 800;
  line-height: 1;
  letter-spacing: -1px;
}

.orange-highlight {
  color: var(--accent-orange);
}

.card-dark .kpi-unit {
  font-size: 15px;
  font-weight: 600;
  color: #f1f5f9;
  margin-left: 6px;
}

.card-dark .kpi-sub-value {
  font-size: 13px;
  font-weight: 600;
  color: #cbd5e1;
  margin-top: 10px;
}

.card-dark .sub-label {
  font-size: 12px;
  font-weight: 500;
  color: #64748b;
  margin-left: 4px;
}

/* Light Card */
.card-light {
  background-color: var(--light-card-bg);
  border-radius: var(--radius-md);
  padding: 20px 22px;
  border: 1px solid var(--light-border);
  box-shadow: var(--shadow-sm);
  display: flex;
  flex-direction: column;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.card-light:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-md);
}

.kpi-icon-header {
  margin-bottom: 8px;
}

.icon-bubble {
  width: 28px;
  height: 28px;
  border-radius: 6px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 13px;
}

.icon-bubble.orange-bg {
  background-color: #ffedd5;
  color: #ea580c;
}

.icon-bubble.gray-bg {
  background-color: #f1f5f9;
  color: #64748b;
}

.card-light .kpi-title {
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 0.5px;
  color: #64748b;
  margin-bottom: 10px;
}

.card-light .kpi-big-num {
  font-size: 30px;
  font-weight: 800;
  color: #0f172a;
  line-height: 1;
  letter-spacing: -0.5px;
}

.card-light .kpi-sub-value {
  font-size: 13px;
  font-weight: 600;
  color: #334155;
  margin-top: 10px;
}

.card-light .sub-label {
  font-size: 12px;
  font-weight: 500;
  color: #94a3b8;
  margin-left: 4px;
}

.currency-symbol {
  font-family: sans-serif;
  margin-right: 1px;
}

/* ==========================================================================
   MIDDLE SECTION: LEADERBOARD & DESTINATIONS
   ========================================================================== */

.middle-section {
  display: grid;
  grid-template-columns: 1fr 310px;
  gap: 16px;
  margin-bottom: 20px;
}

/* Common Panel Header */
.panel-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  padding-bottom: 12px;
  border-bottom: 1px solid var(--light-border-subtle);
}

.panel-header.dark-header {
  border-bottom: 1px solid var(--dark-border);
}

.panel-title {
  display: flex;
  align-items: center;
  gap: 8px;
}

.panel-title h2 {
  font-size: 12px;
  font-weight: 800;
  letter-spacing: 0.6px;
  color: #64748b;
  text-transform: uppercase;
}

.card-dark .panel-title h2 {
  color: #94a3b8;
}

.title-icon {
  font-size: 13px;
  color: #94a3b8;
}

.live-indicator {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  font-size: 11px;
  font-weight: 600;
  color: #10b981;
  background-color: #ecfdf5;
  padding: 3px 8px;
  border-radius: var(--radius-pill);
}

.pulse-dot {
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background-color: #10b981;
  box-shadow: 0 0 0 2px rgba(16, 185, 129, 0.2);
  animation: pulse 1.8s infinite;
}

@keyframes pulse {
  0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7); }
  70% { transform: scale(1); box-shadow: 0 0 0 5px rgba(16, 185, 129, 0); }
  100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
}

/* Leaderboard Table */
.table-responsive {
  overflow-x: auto;
  width: 100%;
}

.leaderboard-table {
  width: 100%;
  border-collapse: collapse;
  text-align: left;
  font-size: 12px;
}

.leaderboard-table thead th {
  font-size: 11px;
  font-weight: 700;
  color: #94a3b8;
  letter-spacing: 0.5px;
  padding: 8px 12px;
  border-bottom: 1px solid var(--light-border);
  white-space: nowrap;
}

.leaderboard-table tbody tr {
  border-bottom: 1px solid #f1f5f9;
  transition: background-color 0.15s ease;
}

.leaderboard-table tbody tr:last-child {
  border-bottom: none;
}

.leaderboard-table tbody tr:hover {
  background-color: #f8fafc;
}

.leaderboard-table td {
  padding: 10px 12px;
  vertical-align: middle;
  white-space: nowrap;
  font-weight: 600;
  color: #334155;
}

.cell-rank {
  color: #64748b;
  font-weight: 700;
}

.cell-rep {
  color: #1e293b;
  font-weight: 700;
}

.cell-day {
  line-height: 1.2;
}

.day-orders {
  font-weight: 700;
  color: #1e293b;
}

.day-rev {
  font-size: 11px;
  color: #64748b;
  font-weight: 500;
}

.cell-mtd {
  color: var(--primary-orange);
  font-weight: 800;
  font-size: 13px;
}

.cell-target {
  min-width: 110px;
}

.target-wrapper {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.target-info {
  display: flex;
  align-items: center;
  justify-content: space-between;
  font-size: 11px;
}

.target-pct {
  font-weight: 700;
  color: var(--primary-orange);
}

.target-goal {
  color: #94a3b8;
  font-weight: 600;
}

.progress-track {
  width: 100%;
  height: 4px;
  background-color: #f1f5f9;
  border-radius: 2px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background-color: var(--primary-orange);
  border-radius: 2px;
  transition: width 0.6s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Destinations Panel (Dark Box) */
.destinations-panel {
  display: flex;
  flex-direction: column;
}

.destinations-list {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-top: 4px;
}

.destination-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 12px;
  border-radius: var(--radius-sm);
  background-color: rgba(255, 255, 255, 0.03);
  border: 1px solid rgba(255, 255, 255, 0.05);
  transition: all 0.2s ease;
}

.destination-item:hover {
  background-color: rgba(255, 255, 255, 0.07);
  transform: translateX(2px);
}

.destination-name {
  font-size: 13px;
  font-weight: 600;
  color: #f1f5f9;
  letter-spacing: -0.2px;
}

.destination-count-pill {
  background-color: #272a31;
  color: #ffffff;
  font-size: 12px;
  font-weight: 700;
  padding: 3px 10px;
  border-radius: 6px;
  border: 1px solid #383c46;
  min-width: 28px;
  text-align: center;
}

/* ==========================================================================
   BOTTOM CHARTS SECTION
   ========================================================================== */

.charts-section {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
}

.chart-card {
  padding: 18px 20px;
}

.chart-wrapper {
  position: relative;
  height: 220px;
  width: 100%;
}

/* ==========================================================================
   WALLET SUMMARY MODAL
   ========================================================================== */

.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(15, 23, 42, 0.6);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  padding: 20px;
}

.modal-overlay.hidden {
  display: none;
}

.modal-card {
  background-color: #ffffff;
  border-radius: var(--radius-lg);
  width: 100%;
  max-width: 520px;
  box-shadow: var(--shadow-lg);
  overflow: hidden;
  animation: modalPop 0.2s ease;
}

@keyframes modalPop {
  0% { transform: scale(0.95); opacity: 0; }
  100% { transform: scale(1); opacity: 1; }
}

.modal-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 16px 20px;
  border-bottom: 1px solid var(--light-border);
}

.modal-title {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #1e293b;
}

.modal-title i {
  color: var(--primary-orange);
}

.modal-title h3 {
  font-size: 15px;
  font-weight: 700;
}

.modal-close-btn {
  background: none;
  border: none;
  font-size: 24px;
  line-height: 1;
  color: #94a3b8;
  cursor: pointer;
  padding: 0 4px;
}

.modal-close-btn:hover {
  color: #0f172a;
}

.modal-body {
  padding: 20px;
}

.wallet-balance-card {
  background: linear-gradient(135deg, #18191d 0%, #242730 100%);
  border-radius: var(--radius-md);
  padding: 20px;
  color: #ffffff;
  margin-bottom: 20px;
}

.wb-label {
  font-size: 12px;
  color: #94a3b8;
  font-weight: 600;
}

.wb-amount {
  font-size: 30px;
  font-weight: 800;
  margin: 6px 0 12px;
  color: #ffffff;
}

.wb-badges {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.badge {
  font-size: 11px;
  font-weight: 600;
  padding: 4px 8px;
  border-radius: var(--radius-pill);
}

.green-badge {
  background-color: rgba(16, 185, 129, 0.2);
  color: #34d399;
}

.blue-badge {
  background-color: rgba(59, 130, 246, 0.2);
  color: #60a5fa;
}

.wallet-history-title {
  font-size: 13px;
  font-weight: 700;
  color: #475569;
  margin-bottom: 12px;
}

.wallet-history-list {
  display: flex;
  flex-direction: column;
  gap: 10px;
  max-height: 220px;
  overflow-y: auto;
}

.wallet-tx-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 12px;
  background-color: #f8fafc;
  border: 1px solid var(--light-border);
  border-radius: var(--radius-sm);
}

.tx-info {
  display: flex;
  flex-direction: column;
}

.tx-desc {
  font-size: 13px;
  font-weight: 600;
  color: #1e293b;
}

.tx-date {
  font-size: 11px;
  color: #94a3b8;
}

.tx-amount {
  font-size: 13px;
  font-weight: 700;
  color: #10b981;
}

/* ==========================================================================
   RESPONSIVE DESIGN (TABLET & MOBILE)
   ========================================================================== */

@media (max-width: 1080px) {
  .kpi-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  
  .middle-section {
    grid-template-columns: 1fr;
  }
  
  .charts-section {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 640px) {
  .dashboard-wrapper {
    padding: 14px;
  }
  
  .top-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .header-actions {
    width: 100%;
    justify-content: space-between;
  }
  
  .kpi-grid {
    grid-template-columns: 1fr;
  }
}
'@

[System.IO.File]::WriteAllText("C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard\styles.css", $css, [System.Text.Encoding]::UTF8)
Write-Output "styles.css written successfully!"
