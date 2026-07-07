<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Grab parameters (keeps inputs safe, even if left blank)
    String adminUser = request.getParameter("username");
    
    // Fallback display name for your presentation if the field was left blank
    if (adminUser == null || adminUser.trim().isEmpty()) {
        adminUser = "System Administrator";
    }

    // 2. Automatically set the session attributes without checking credentials
    HttpSession adminSession = request.getSession();
    adminSession.setAttribute("userRole", "admin");
    adminSession.setAttribute("username", adminUser); 
    
    // 3. Instantly forward to the admin dashboard page
    response.sendRedirect("adminDashboard.jsp");
%>