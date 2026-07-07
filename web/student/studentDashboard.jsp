<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>My Dashboard</title>
    
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/studentDashboardStyle.css?v=1.0">
    <link rel="stylesheet" type="text/css" href="../CSS/navbarStyle.css?v=1.2">
    
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;0,9..40,800&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<jsp:include page="/navbar.jsp" />

<main class="main-content">

    <div class="greeting">
        <h2>Good morning, Azim 👋</h2>
        <p>Here's what's happening with your reports</p>
    </div>

    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-number">3</div>
            <div class="stat-label">Total Reports</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">2</div>
            <div class="stat-label">Lost Items</div>
        </div>
        <div class="stat-card">
            <div class="stat-number">1</div>
            <div class="stat-label">Found Items</div>
        </div>
    </div>

    <div class="card">
        <div class="card-title"><i class="fas fa-list-ul"></i> Your Recent Reports</div>
        <div class="report-list">

            <div class="report-item">
                <div class="report-emoji">🎒</div>
                <div class="report-details">
                    <div class="report-header">
                        <span class="item-name">Blue Backpack</span>
                        <span class="badge lost">Lost</span>
                    </div>
                    <div class="report-meta">
                        <span><i class="fas fa-map-pin"></i> Central Library</span>
                        <span><i class="far fa-calendar"></i> May 20, 2026</span>
                    </div>
                    <div class="report-desc">Navy blue backpack with laptop compartment and water bottle pocket.</div>
                </div>
            </div>

            <div class="report-item">
                <div class="report-emoji">💧</div>
                <div class="report-details">
                    <div class="report-header">
                        <span class="item-name">Water Bottle</span>
                        <span class="badge lost">Lost</span>
                    </div>
                    <div class="report-meta">
                        <span><i class="fas fa-map-pin"></i> Cafeteria</span>
                        <span><i class="far fa-calendar"></i> May 17, 2026</span>
                    </div>
                    <div class="report-desc">Black Thermos bottle with blue lid, stainless steel.</div>
                </div>
            </div>

            <div class="report-item">
                <div class="report-emoji">🪪</div>
                <div class="report-details">
                    <div class="report-header">
                        <span class="item-name">Student Card</span>
                        <span class="badge found">Found</span>
                    </div>
                    <div class="report-meta">
                        <span><i class="fas fa-map-pin"></i> Block A Corridor</span>
                        <span><i class="far fa-calendar"></i> May 17, 2026</span>
                    </div>
                    <div class="report-desc">Student ID card for Ahmad Syafiq, found near vending machine.</div>
                </div>
            </div>

        </div>
    </div>

    <footer>Helping people reconnect with their lost belongings — quickly and safely.</footer>
</main>

</body>
</html>