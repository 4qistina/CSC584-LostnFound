<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Dynamically retrieve the current request URI path
    String currentURI = request.getRequestURI();

    // Retrieve the user role set during login from the session
    // Defaults to "student" if nothing is in the session yet, just to prevent breaking
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null) {
        userRole = "student"; 
    }
%>
<nav class="navbar">

    <% if ("admin".equalsIgnoreCase(userRole)) { %>
        <div class="navbar-logo" onclick="window.location.href='${pageContext.request.contextPath}/admin/adminProfile.jsp'" style="cursor: pointer;">
            Lost<span>Found</span> <small style="font-size: 12px; color: black;">(Admin)</small>
        </div>
    <% } else { %>
        <div class="navbar-logo" onclick="window.location.href='${pageContext.request.contextPath}/student/studentProfile.jsp'" style="cursor: pointer;">
            Lost<span>Found</span>
        </div>
    <% } %>

    <ul class="navbar-menu">
        <% if ("admin".equalsIgnoreCase(userRole)) { %>
            <li>
                <a href="${pageContext.request.contextPath}/admin/adminDashboard.jsp" 
                   class="<%= currentURI.contains("adminDashboard.jsp") ? "active" : "" %>">Dashboard</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/itemListing.jsp" 
                   class="<%= currentURI.contains("itemListing.jsp") ? "active" : "" %>">Report Listings</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/admin/adminManageReport.jsp" 
                   class="<%= currentURI.contains("adminManageReport.jsp") ? "active" : "" %>">Manage Report</a>
            </li>
            
        <% } else { %>
            <li>
                <a href="${pageContext.request.contextPath}/student/studentDashboard.jsp" 
                   class="<%= currentURI.contains("studentDashboard.jsp") ? "active" : "" %>">Dashboard</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/itemListing.jsp" 
                   class="<%= currentURI.contains("itemListing.jsp") ? "active" : "" %>">Report Listing</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/student/studentManageReport.jsp" 
                   class="<%= currentURI.contains("studentManageReport.jsp") ? "active" : "" %>">Manage Report</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/student/studentProfile.jsp" 
                   class="<%= currentURI.contains("studentProfile.jsp") ? "active" : "" %>">Profile</a>
            </li>
        <% } %>
        
        <li>
            <a href="${pageContext.request.contextPath}/index.html" class="logout-btn">Logout</a>
        </li>
    </ul>
</nav>