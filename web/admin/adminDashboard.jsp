<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>Admin Dashboard</title>
    
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;0,9..40,800&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/adminDashboardStyle.css?v=1.0">
    <link rel="stylesheet" type="text/css" href="../CSS/navbarStyle.css?v=1.2">
</head>
<body>

<jsp:include page="/navbar.jsp" />

<main class="main-content">
    <div class="greeting">
        <h2>Welcome Back, Admin 👋</h2>
        <p>Overview of all system lost &amp; found activities</p>
    </div>

    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-icon-wrap lost"><i class="fas fa-clipboard-list"></i></div>
            <div class="stat-number">47</div>
            <div class="stat-label">Total Reports</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon-wrap found"><i class="fas fa-search"></i></div>
            <div class="stat-number">28</div>
            <div class="stat-label">Lost Items</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon-wrap pending"><i class="fas fa-hand-holding-heart"></i></div>
            <div class="stat-number">19</div>
            <div class="stat-label">Found Items</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon-wrap critical"><i class="fas fa-hourglass-half"></i></div>
            <div class="stat-number">64%</div>
            <div class="stat-label">Avg. Return Rate</div>
        </div>
    </div>

    <div class="dashboard-split-layout">
        
        <div class="main-reports-pane">
            <div class="card">
                <div class="card-title"><i class="fas fa-shield-halved"></i> Global System Reports</div>
                <div class="report-list">

                    <div class="report-item">
                        <div class="report-emoji">🎒</div>
                        <div class="report-details">
                            <div class="report-header">
                                <span class="item-name">Blue Backpack</span>
                                <span class="badge lost">Lost</span>
                            </div>
                            <div class="report-meta">
                                <span><i class="fas fa-user"></i> Ahmad Syafiq</span>
                                <span><i class="fas fa-map-pin"></i> Central Library</span>
                                <span><i class="far fa-calendar"></i> May 20, 2026</span>
                            </div>
                            <div class="report-desc">Navy blue backpack with laptop compartment and water bottle pocket.</div>
                        </div>
                    </div>

                    <div class="report-item">
                        <div class="report-emoji">📱</div>
                        <div class="report-details">
                            <div class="report-header">
                                <span class="item-name">iPhone 15 Pro</span>
                                <span class="badge found">Found</span>
                            </div>
                            <div class="report-meta">
                                <span><i class="fas fa-user"></i> Jane Smith</span>
                                <span><i class="fas fa-map-pin"></i> Block B Lobby</span>
                                <span><i class="far fa-calendar"></i> May 21, 2026</span>
                            </div>
                            <div class="report-desc">Natural titanium iPhone found sitting on top of the lounge reception counter.</div>
                        </div>
                    </div>

                    <div class="report-item">
                        <div class="report-emoji">🔑</div>
                        <div class="report-details">
                            <div class="report-header">
                                <span class="item-name">Car Keys (Toyota)</span>
                                <span class="badge lost">Lost</span>
                            </div>
                            <div class="report-meta">
                                <span><i class="fas fa-user"></i> Nurul Ain</span>
                                <span><i class="fas fa-map-pin"></i> Parking Lot C</span>
                                <span><i class="far fa-calendar"></i> May 22, 2026</span>
                            </div>
                            <div class="report-desc">Toyota key fob with a small red leather keychain attachment.</div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <div class="side-widgets-pane">
            
            <div class="card">
                <div class="card-title"><i class="fas fa-chart-simple"></i> Weekly Metrics &amp; Return Rate</div>
                
                <div class="chart-body" id="weekChart"></div>
                
                <div class="chart-legend">
                    <span><span class="legend-dot lost"></span>Lost</span>
                    <span><span class="legend-dot found"></span>Found</span>
                    <span><span class="legend-dot rate"></span>Return Rate (%)</span>
                </div>
            </div>

            <div class="card">
                <div class="card-title"><i class="fas fa-pie-chart"></i> Top Lost Categories</div>
                <div class="category-distribution-list">
                    
                    <div class="cat-progress-item">
                        <div class="cat-progress-meta">
                            <span class="cat-name"><i class="fas fa-laptop-code"></i> Electronics</span>
                            <span class="cat-percentage">42%</span>
                        </div>
                        <div class="cat-progress-track">
                            <div class="cat-progress-bar color-electronics" style="width: 42%"></div>
                        </div>
                    </div>

                    <div class="cat-progress-item">
                        <div class="cat-progress-meta">
                            <span class="cat-name"><i class="fas fa-wallet"></i> Keys &amp; Wallets</span>
                            <span class="cat-percentage">28%</span>
                        </div>
                        <div class="cat-progress-track">
                            <div class="cat-progress-bar color-keys" style="width: 28%"></div>
                        </div>
                    </div>

                    <div class="cat-progress-item">
                        <div class="cat-progress-meta">
                            <span class="cat-name"><i class="fas fa-id-card"></i> Cards &amp; IDs</span>
                            <span class="cat-percentage">18%</span>
                        </div>
                        <div class="cat-progress-track">
                            <div class="cat-progress-bar color-cards" style="width: 18%"></div>
                        </div>
                    </div>

                    <div class="cat-progress-item">
                        <div class="cat-progress-meta">
                            <span class="cat-name"><i class="fas fa-shirt"></i> Clothing &amp; Bags</span>
                            <span class="cat-percentage">12%</span>
                        </div>
                        <div class="cat-progress-track">
                            <div class="cat-progress-bar color-bags" style="width: 12%"></div>
                        </div>
                    </div>

                </div>
            </div>

        </div>

    </div>

    <footer>Helping people reconnect with their lost belongings — quickly and safely.</footer>
</main>

<script>
document.addEventListener("DOMContentLoaded", function() {
    const days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    const lostData  = [5, 3, 8, 4, 7, 6, 2];
    const foundData = [3, 2, 4, 5, 3, 4, 1];
    
    // Success rate values dynamically computed or defined for display
    const rateData  = [60, 66, 50, 100, 42, 66, 50]; 
    
    const maxVolume = 9;
    const maxChartHeight = 85;
    
    const container = document.getElementById('weekChart');
    if (container) {
        container.innerHTML = ''; 
        days.forEach((day, i) => {
            const lH = Math.max(4, (lostData[i] / maxVolume) * maxChartHeight);
            const fH = Math.max(4, (foundData[i] / maxVolume) * maxChartHeight);
            
            // Map 0-100% data relative to the chart's max height threshold variable
            const rH = (rateData[i] / 100) * maxChartHeight;
            
            const col = document.createElement('div');
            col.className = 'chart-col';
            col.innerHTML = `
                <div class="bars">
                    <div class="bar lost" style="height:${lH}px" title="Lost: ${lostData[i]}"></div>
                    <div class="bar found" style="height:${fH}px" title="Found: ${foundData[i]}"></div>
                    <div class="rate-indicator-wrapper" style="bottom: ${rH}px;">
                        <span class="rate-pill" title="Return Rate: ${rateData[i]}%">${rateData[i]}%</span>
                    </div>
                </div>
                <span class="day-lbl">${day}</span>`;
            container.appendChild(col);
        });
    }
});
</script>
</body>
</html>