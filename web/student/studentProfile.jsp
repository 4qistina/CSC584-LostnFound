<%-- 
    Document   : studentProfile
    Created on : May 27, 2026, 7:08:03 PM
    Author     : nurai
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Lost - Manage Profile</title>
    <link rel="stylesheet" type="text/css" href="../CSS/studentProfileStyle.css?v=1.2">
    <link rel="stylesheet" type="text/css" href="../CSS/navbarStyle.css?v=1.2">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/CSS/studentDashboardStyle.css?v=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,500,700" rel="stylesheet">
</head>
<body>
    
    <jsp:include page="/navbar.jsp" />

    <div class="container">
        <div class="profile-card">
            <div class="profile-header">
                <h2>Manage Profile</h2>
                <p>Edit your profile here</p>
            </div>
            
            <form action="profile.jsp" method="POST">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label for="studentName">Student Name</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-id-card"></i>
                            <input type="text" id="studentName" name="studentName" value="Muhammad Arif" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="studentId">Student ID</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-graduation-cap"></i>
                            <input type="text" id="studentId" name="studentId" value="2025423176" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone Number</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-phone"></i>
                            <input type="text" id="phone" name="phone" value="0134567890" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="progCode">Program Code</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-code-branch"></i>
                            <input type="text" id="progCode" name="progCode" value="CS240" required>
                        </div>
                    </div>
                </div>
                
                <div class="section-divider">
                    <h3><i class="fa-solid fa-shield-halved"></i> Security Settings</h3>
                </div>
                
                <div class="form-grid">
                    <div class="form-group">
                        <label for="newPassword">New Password</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-key"></i>
                            <input type="password" id="newPassword" name="newPassword" placeholder="Enter new password">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-check-double"></i>
                            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Re-enter new password">
                        </div>
                    </div>
                </div>
                
                <div class="action-buttons">
                    <button type="submit" class="btn-save"><i class="fa-solid fa-floppy-disk"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
