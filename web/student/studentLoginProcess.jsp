<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. Grab parameters (optional now, but good to keep so your form inputs don't break)
    String studentID = request.getParameter("studentID");
    
    // Fallback display name for your presentation if the field was left blank
    if (studentID == null || studentID.trim().isEmpty()) {
        studentID = "Demo Student";
    }

    // 2. Automatically set the session attributes without checking credentials
    HttpSession studentSession = request.getSession();
    studentSession.setAttribute("userRole", "student");
    studentSession.setAttribute("username", studentID); 
    
    // 3. Instantly forward to the student dashboard
    response.sendRedirect("studentDashboard.jsp");
%>