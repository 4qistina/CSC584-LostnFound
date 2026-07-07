<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Lost - Register Account</title>

    <link rel="stylesheet" type="text/css" href="../CSS/studentRegisterStyle.css?v=1.1">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,500,700" rel="stylesheet">
</head>
<body>

    <div class="container">
        <div class="register-card">

            <a href="../index.html" class="back-home-link">
                <i class="fa-solid fa-arrow-left"></i> Back to Home
            </a>

            <div class="register-header">
                <h2>
                    Register Account
                </h2>
                <p>
                    Create your student account to access the Lost & Found system.
                </p>
            </div>

            <form action="login.jsp" method="POST">
                <div class="form-grid">

                    <div class="form-group full-width">
                        <label for="fullname">Full Name</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-user"></i>
                            <input type="text" id="fullname" name="fullname" placeholder="Enter full name" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-envelope"></i>
                            <input type="email" id="email" name="email" placeholder="name@gmail.com" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="studentID">Student ID</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-graduation-cap"></i>
                            <input type="text" id="studentID" name="studentID" placeholder="2025123456" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="PhoneNumb">Phone Number</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-phone"></i>
                            <input type="text" id="PhoneNumb" name="PhoneNumb" placeholder="0123456789" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="input-wrapper">
                            <i class="fa-solid fa-lock"></i>
                            <input type="password" id="password" name="password" placeholder="Create password" required>
                        </div>
                    </div>

                </div>

                <div class="action-buttons">
                    <button type="submit" class="btn-register">
                        <i class="fa-solid fa-user-plus"></i>
                        Create Account
                    </button>
                </div>
            </form>

            <div class="switch-page">
                Already have an account? 
                <a href="studentLogin.jsp">Login here</a>
            </div>

        </div>
    </div>

</body>
</html>