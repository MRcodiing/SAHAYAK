<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>SAHAYAK | Disaster Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="views/css/style.css">
</head>

<body>

    <jsp:include page="views/common/header.jsp" />

    <section class="hero-section">
        <div class="hero-content">
            <h1>Preparedness Saves Lives</h1>
            <p>
                A centralized platform designed to coordinate disaster response,
                manage trained volunteers and ensure efficient resource distribution
                during emergencies.
            </p>
            <a href="login.jsp" class="hero-btn">SECURE SYSTEM ACCESS</a>
        </div>
    </section>

    <section class="features">
        <h2>System Roles</h2>
        <div class="cards">
            <div class="role-card">
                <i class="fas fa-user-shield"></i>
                <h3>Field Trainees</h3>
                <p>Enroll in disaster preparedness training programs and obtain certifications.</p>
            </div>
            <div class="role-card">
                <i class="fas fa-handshake-angle"></i>
                <h3>Volunteers</h3>
                <p>Coordinate missions, manage field operations and report real-time information.</p>
            </div>
            <div class="role-card">
                <i class="fas fa-user-tie"></i>
                <h3>System Heads</h3>
                <p>Administrative command center for monitoring and resource allocation.</p>
            </div>
        </div>
    </section>

    <section class="about">
        <h2>About Disaster Management System</h2>
        <p>
            The Disaster Management System (DMS) is designed to streamline communication, 
            training, and operational coordination during natural disasters and emergency situations.
        </p>
    </section>

    <jsp:include page="views/common/footer.jsp" />

</body>
</html>