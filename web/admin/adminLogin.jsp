<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="../CSS/studentLoginStyle.css?v=1.3">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,500,700" rel="stylesheet">
</head>
<body>

    <div class="container">
        <div class="register-card">

            <a href="../index.html" class="back-home-link">
                <i class="fa-solid fa-arrow-left"></i> Back to Home
            </a>

            <div class="register-header">
                <h2>Admin Login</h2>
            </div>

            <% if ("invalid".equals(request.getParameter("error"))) { %>
                <div style="color: #dc2626; background: #fee2e2; padding: 10px; border-radius: 8px; text-align: center; margin-bottom: 15px; font-size: 14px; font-weight: 500;">
                    <i class="fa-solid fa-circle-exclamation"></i> Invalid Username or Password!
                </div>
            <% } %>

            <form action="adminLoginProcess.jsp" method="POST">
                <div class="form-grid single-column">

                    <div class="form-group">
                        <label for="username">Username</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-user-shield"></i>
                            <input type="text" id="username" name="username" placeholder="Enter 'admin'" autocomplete="off" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-lock"></i>
                            <input type="password" id="password" name="password" placeholder="Enter 'admin123'" autocomplete="off" required>
                        </div>
                    </div>

                </div>

                <div class="action-buttons">
                    <button type="submit" class="btn-register">
                        Login
                        <i class="fa-solid fa-right-to-bracket"></i>
                    </button>
                </div>
            </form>

        </div>
    </div>

</body>
</html>