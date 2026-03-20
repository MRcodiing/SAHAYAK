<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>DMS | Secure Login</title>
    <link rel="stylesheet" href="views/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

    <jsp:include page="views/common/header.jsp" />

    <div class="login-container">
        <div class="login-card">
            <h2 style="color: var(--dark); margin-bottom: 5px;">Access Portal</h2>
            <p style="color: #666; font-size: 0.9rem; margin-bottom: 25px;">Select your role and enter credentials</p>

            <form action="LoginServlet" method="POST">
                <div class="role-toggle">
                    <input type="radio" name="role" value="TRAINEE" id="trainee" checked>
                    <label for="trainee">Trainee</label>

                    <input type="radio" name="role" value="VOLUNTEER" id="volunteer">
                    <label for="volunteer">Volunteer</label>

                    <input type="radio" name="role" value="HEAD" id="head">
                    <label for="head">Head</label>
                </div>

                <div class="input-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Email Address" required>
                </div>

                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Password" required>
                </div>

                <button type="submit" class="nav-btn" style="width: 100%; border: none; padding: 15px; cursor: pointer; border-radius: 8px;">
                    SIGN IN TO DASHBOARD
                </button>
            </form>

            <c:if test="${not empty error}">
                <div style="margin-top: 15px; color: var(--primary-red); font-size: 0.85rem; font-weight: bold;">
                    <i class="fas fa-exclamation-circle"></i> ${error}
                </div>
            </c:if>
        </div>
    </div>

    <jsp:include page="views/common//footer.jsp" />

</body>
</html>