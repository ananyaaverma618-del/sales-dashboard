$appJs = @'
/**
 * VOYX PERFORMANCE DASHBOARD - MAIN CONTROLLER & UI LOGIC
 */

document.addEventListener('DOMContentLoaded', async () => {
  // UI Element References
  const dateInput = document.getElementById('dateInput');
  const datePickerBtn = document.getElementById('datePickerBtn');
  const currentDateDisplay = document.getElementById('currentDateDisplay');
  const syncBanner = document.getElementById('syncBanner');
  
  // KPI Elements
  const todayOrdersEl = document.getElementById('todayOrders');
  const todayRevenueEl = document.getElementById('todayRevenue');
  const mtdLabelEl = document.getElementById('mtdLabel');
  const mtdOrdersEl = document.getElementById('mtdOrders');
  const mtdRevenueEl = document.getElementById('mtdRevenue');
  const prevSameDayOrdersEl = document.getElementById('prevSameDayOrders');
  const prevSameDayRevenueEl = document.getElementById('prevSameDayRevenue');
  const prevMonthOrdersEl = document.getElementById('prevMonthOrders');
  const prevMonthRevenueEl = document.getElementById('prevMonthRevenue');
  
  // Table & Destinations
  const leaderboardTbody = document.getElementById('leaderboardTableBody');
  const destinationsList = document.getElementById('destinationsList');
  
  // Navigation & Modals
  const downloadCsvBtn = document.getElementById('downloadCsvBtn');
  const walletTabBtn = document.getElementById('walletTabBtn');
  const dashboardTabBtn = document.getElementById('dashboardTabBtn');
  const walletModal = document.getElementById('walletModal');
  const closeWalletModal = document.getElementById('closeWalletModal');
  const walletHistoryList = document.getElementById('walletHistoryList');
  const logoutBtn = document.getElementById('logoutBtn');

  // Chart Instances
  let dailyChartInstance = null;
  let monthlyChartInstance = null;
  let currentDashboardData = null;

  // Format Date for UI (e.g. "30 Jun 2026")
  function formatDateDisplay(dateStr) {
    const d = new Date(dateStr + 'T00:00:00');
    const day = d.getDate();
    const month = d.toLocaleString('en-US', { month: 'short' });
    const year = d.getFullYear();
    return `${day} ${month} ${year}`;
  }

  // Format Currency Amount to '₹16.76K' or '₹932'
  function formatCurrency(amount) {
    if (amount >= 10000000) {
      return `₹${(amount / 10000000).toFixed(2)}Cr`;
    } else if (amount >= 100000) {
      return `₹${(amount / 100000).toFixed(2)}L`;
    } else if (amount >= 1000) {
      return `₹${(amount / 1000).toFixed(amount >= 10000 ? 2 : 1)}K`;
    }
    return `₹${Math.round(amount)}`;
  }

  // Format Day Revenue (e.g., "₹4.7" or "0")
  function formatDayRev(dayOrders, dayRev) {
    if (!dayOrders || dayOrders === 0) return '';
    const inThousands = (dayRev / 1000).toFixed(1);
    return `₹${inThousands}`;
  }

  // 1. Render KPI Cards
  function renderKPICards(data, dateStr) {
    const d = new Date(dateStr + 'T00:00:00');
    const monthName = d.toLocaleString('en-US', { month: 'long' }).toUpperCase();
    
    // Card 1
    todayOrdersEl.textContent = data.today.orders;
    todayRevenueEl.innerHTML = `<span class="currency-symbol">₹</span>${(data.today.revenue / 1000).toFixed(2)}K <span class="sub-label">Revenue</span>`;
    
    // Card 2
    mtdLabelEl.textContent = `${monthName} MTD`;
    mtdOrdersEl.textContent = data.mtd.orders;
    mtdRevenueEl.innerHTML = `<span class="currency-symbol">₹</span>${(data.mtd.revenue / 1000).toFixed(2)}K <span class="sub-label">Revenue</span>`;
    
    // Card 3
    prevSameDayOrdersEl.textContent = data.prevSameDay.orders;
    prevSameDayRevenueEl.innerHTML = `<span class="currency-symbol">₹</span>${(data.prevSameDay.revenue / 1000).toFixed(2)}K <span class="sub-label">Revenue</span>`;
    
    // Card 4
    prevMonthOrdersEl.textContent = data.prevMonth.orders;
    prevMonthRevenueEl.innerHTML = `<span class="currency-symbol">₹</span>${(data.prevMonth.revenue / 1000).toFixed(2)}K <span class="sub-label">Revenue</span>`;
  }

  // 2. Render Leaderboard Table
  function renderLeaderboard(leaderboard) {
    leaderboardTbody.innerHTML = '';
    
    leaderboard.forEach(rep => {
      const tr = document.createElement('tr');
      
      const dayRevText = formatDayRev(rep.dayOrders, rep.dayRev);
      const targetPct = rep.targetPct || Math.round((rep.mtdOrders / (rep.targetGoal || 200)) * 100);
      const progressWidth = Math.min(targetPct, 100);
      
      tr.innerHTML = `
        <td class="cell-rank">${rep.rank}</td>
        <td class="cell-rep">${rep.name}</td>
        <td class="cell-day">
          <div class="day-orders">${rep.dayOrders}</div>
          ${dayRevText ? `<div class="day-rev">${dayRevText}</div>` : ''}
        </td>
        <td class="cell-mtd">${rep.mtdOrders}</td>
        <td class="cell-mtdrev">${formatCurrency(rep.mtdRev)}</td>
        <td class="cell-arpu">₹${rep.arpu}</td>
        <td class="cell-target">
          <div class="target-wrapper">
            <div class="target-info">
              <span class="target-pct">${targetPct}%</span>
              <span class="target-goal">${rep.targetGoal || 200}</span>
            </div>
            <div class="progress-track">
              <div class="progress-fill" style="width: ${progressWidth}%"></div>
            </div>
          </div>
        </td>
        <td class="cell-prev">${rep.prevMonthCount || 0}</td>
      `;
      
      leaderboardTbody.appendChild(tr);
    });
  }

  // 3. Render Top Destinations
  function renderDestinations(destinations) {
    destinationsList.innerHTML = '';
    
    destinations.forEach(dest => {
      const item = document.createElement('div');
      item.className = 'destination-item';
      item.innerHTML = `
        <span class="destination-name">${dest.name}</span>
        <span class="destination-count-pill">${dest.count}</span>
      `;
      destinationsList.appendChild(item);
    });
  }

  // 4. Render Daily Summary Chart
  function renderDailyChart(dailyData) {
    const ctx = document.getElementById('dailySummaryChart').getContext('2d');
    
    const labels = dailyData.map(d => d.day);
    const values = dailyData.map(d => d.orders);
    
    if (dailyChartInstance) {
      dailyChartInstance.destroy();
    }

    dailyChartInstance = new Chart(ctx, {
      type: 'line',
      data: {
        labels: labels,
        datasets: [{
          data: values,
          borderColor: '#e15217',
          backgroundColor: '#e15217',
          borderWidth: 2,
          pointRadius: 3.5,
          pointHoverRadius: 6,
          pointBackgroundColor: '#e15217',
          pointBorderColor: '#ffffff',
          pointBorderWidth: 1.5,
          fill: false,
          tension: 0.25
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false },
          tooltip: {
            backgroundColor: '#18191d',
            titleColor: '#f1f5f9',
            bodyColor: '#f1f5f9',
            padding: 10,
            cornerRadius: 8,
            displayColors: false,
            callbacks: {
              title: (items) => `Date: ${items[0].label}`,
              label: (context) => `Orders: ${context.parsed.y}`
            }
          }
        },
        scales: {
          x: {
            grid: { display: false },
            ticks: {
              color: '#94a3b8',
              font: { size: 10, family: 'Plus Jakarta Sans' },
              maxRotation: 45,
              autoSkip: true,
              maxTicksLimit: 15
            }
          },
          y: {
            grid: {
              color: '#f1f5f9',
              drawBorder: false
            },
            ticks: {
              color: '#94a3b8',
              font: { size: 10, family: 'Plus Jakarta Sans' },
              stepSize: 10
            },
            beginAtZero: true,
            suggestedMax: 60
          }
        }
      }
    });
  }

  // 5. Render Monthly Summary Chart
  function renderMonthlyChart(monthlyData) {
    const ctx = document.getElementById('monthlySummaryChart').getContext('2d');
    
    const labels = monthlyData.map(m => m.month);
    const values = monthlyData.map(m => m.total);
    
    if (monthlyChartInstance) {
      monthlyChartInstance.destroy();
    }

    monthlyChartInstance = new Chart(ctx, {
      type: 'line',
      data: {
        labels: labels,
        datasets: [{
          data: values,
          borderColor: '#e15217',
          backgroundColor: '#e15217',
          borderWidth: 2,
          pointRadius: 4,
          pointHoverRadius: 6.5,
          pointBackgroundColor: '#e15217',
          pointBorderColor: '#ffffff',
          pointBorderWidth: 1.5,
          fill: false,
          tension: 0.35
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false },
          tooltip: {
            backgroundColor: '#18191d',
            titleColor: '#f1f5f9',
            bodyColor: '#f1f5f9',
            padding: 10,
            cornerRadius: 8,
            displayColors: false,
            callbacks: {
              title: (items) => `Month: ${items[0].label}`,
              label: (context) => `Total Volume: ${context.parsed.y} Orders`
            }
          }
        },
        scales: {
          x: {
            grid: { display: false },
            ticks: {
              color: '#94a3b8',
              font: { size: 10, family: 'Plus Jakarta Sans' }
            }
          },
          y: {
            grid: {
              color: '#f1f5f9',
              drawBorder: false
            },
            ticks: {
              color: '#94a3b8',
              font: { size: 10, family: 'Plus Jakarta Sans' },
              stepSize: 200
            },
            beginAtZero: true,
            suggestedMax: 1200
          }
        }
      }
    });
  }

  // 6. Refresh Dashboard
  async function loadDashboard(dateStr) {
    syncBanner.classList.remove('hidden');
    currentDateDisplay.textContent = formatDateDisplay(dateStr);
    
    try {
      const data = await window.VoyxDataService.getDashboardData(dateStr);
      currentDashboardData = data;
      
      renderKPICards(data, dateStr);
      renderLeaderboard(data.leaderboard);
      renderDestinations(data.destinations);
      renderDailyChart(data.dailySummary);
      renderMonthlyChart(data.monthlySummary);
    } catch (err) {
      console.error('Failed to load dashboard data:', err);
    } finally {
      syncBanner.classList.add('hidden');
    }
  }

  // 7. CSV Export Generator
  function downloadCSV() {
    if (!currentDashboardData) return;
    
    const dateStr = dateInput.value || '2026-06-30';
    let csv = 'VOYX PERFORMANCE DASHBOARD REPORT\n';
    csv += `Generated Date: ${dateStr}\n\n`;
    
    // KPI Section
    csv += '--- KEY METRICS ---\n';
    csv += `Today Orders,${currentDashboardData.today.orders}\n`;
    csv += `Today Revenue,INR ${currentDashboardData.today.revenue}\n`;
    csv += `MTD Orders,${currentDashboardData.mtd.orders}\n`;
    csv += `MTD Revenue,INR ${currentDashboardData.mtd.revenue}\n`;
    csv += `Prev Month Same Day Orders,${currentDashboardData.prevSameDay.orders}\n`;
    csv += `Prev Month Full Orders,${currentDashboardData.prevMonth.orders}\n\n`;
    
    // Leaderboard Section
    csv += '--- SALES LEADERBOARD ---\n';
    csv += 'Rank,Sales Representative,Day Orders,Day Revenue,MTD Orders,MTD Revenue,ARPU,Target %,Target Goal,Prev Month Orders\n';
    
    currentDashboardData.leaderboard.forEach(r => {
      csv += `${r.rank},"${r.name}",${r.dayOrders},${r.dayRev},${r.mtdOrders},${r.mtdRev},${r.arpu},${r.targetPct}%,${r.targetGoal},${r.prevMonthCount}\n`;
    });
    
    csv += '\n--- TOP DESTINATIONS ---\n';
    csv += 'Destination,Total Orders\n';
    currentDashboardData.destinations.forEach(d => {
      csv += `"${d.name}",${d.count}\n`;
    });

    const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.setAttribute('href', url);
    link.setAttribute('download', `voyx-dashboard-report-${dateStr}.csv`);
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  }

  // 8. Render Wallet Transactions
  function populateWalletTransactions() {
    const mockTxs = [
      { desc: 'Commission Payout - Faizan (May 26)', date: '05 Jun 2026', amount: '+₹42,500.00' },
      { desc: 'Monthly Commission - Talha', date: '05 Jun 2026', amount: '+₹31,200.00' },
      { desc: 'Direct Settlement to Bank A/C', date: '02 Jun 2026', amount: '-₹75,000.00' },
      { desc: 'Team Performance Incentive Bonus', date: '01 Jun 2026', amount: '+₹25,000.00' },
      { desc: 'Gateway Reconciliation Credit', date: '28 May 2026', amount: '+₹14,550.00' }
    ];

    walletHistoryList.innerHTML = '';
    mockTxs.forEach(tx => {
      const item = document.createElement('div');
      item.className = 'wallet-tx-item';
      item.innerHTML = `
        <div class="tx-info">
          <span class="tx-desc">${tx.desc}</span>
          <span class="tx-date">${tx.date}</span>
        </div>
        <span class="tx-amount" style="color: ${tx.amount.startsWith('+') ? '#10b981' : '#ef4444'}">${tx.amount}</span>
      `;
      walletHistoryList.appendChild(item);
    });
  }

  // Event Listeners
  dateInput.addEventListener('change', (e) => {
    loadDashboard(e.target.value);
  });

  downloadCsvBtn.addEventListener('click', downloadCSV);

  walletTabBtn.addEventListener('click', () => {
    populateWalletTransactions();
    walletModal.classList.remove('hidden');
  });

  closeWalletModal.addEventListener('click', () => {
    walletModal.classList.add('hidden');
  });

  walletModal.addEventListener('click', (e) => {
    if (e.target === walletModal) {
      walletModal.classList.add('hidden');
    }
  });

  logoutBtn.addEventListener('click', () => {
    if (confirm('Are you sure you want to log out of Voyx Dashboard?')) {
      alert('Logged out successfully.');
    }
  });

  // Initial Load
  loadDashboard(dateInput.value);
});
'@

[System.IO.File]::WriteAllText("C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard\app.js", $appJs, [System.Text.Encoding]::UTF8)
Write-Output "app.js written successfully!"
