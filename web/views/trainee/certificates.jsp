<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | View Certificate</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Great+Vibes&family=Montserrat:wght@400;600&display=swap');

        :root {
            --dms-red: #ff4d4d;
            --sidebar-bg: #1e2125;
        }

        body {
            background-color: #f4f4f4;
            font-family: 'Montserrat', sans-serif;
            margin: 0;
        }

        /* Sidebar Styling (Matching image_11a017.png) */
        .sidebar {
            background-color: var(--sidebar-bg);
            min-height: 100vh;
            position: fixed;
            width: 240px;
            color: white;
            padding-top: 20px;
            z-index: 1000;
        }

        .sidebar-brand {
            padding: 20px 25px;
            font-size: 1.4rem;
            font-weight: bold;
            border-bottom: 1px solid #343a40;
            margin-bottom: 20px;
        }

        .nav-link {
            color: #b0b0b0;
            padding: 15px 25px;
            display: flex;
            align-items: center;
            text-decoration: none;
            transition: 0.3s;
        }

        .nav-link:hover, .nav-link.active {
            color: white;
            background: rgba(255, 77, 77, 0.1);
            border-left: 4px solid var(--dms-red);
        }

        .nav-link i { margin-right: 15px; }
        .logout-btn { color: var(--dms-red) !important; margin-top: 50px; }

        /* Main Content Area */
        .main-content {
            margin-left: 240px;
            padding: 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Premium Certificate Container */
        .certificate-wrapper {
            background: white;
            width: 850px;
            padding: 30px;
            border: 15px solid var(--sidebar-bg);
            box-shadow: 0 20px 50px rgba(0,0,0,0.15);
            position: relative;
            text-align: center;
        }

        .inner-border {
            border: 4px solid var(--dms-red);
            padding: 40px;
            position: relative;
        }

        .cert-header {
            font-family: 'Cinzel', serif;
            font-size: 50px;
            color: var(--sidebar-bg);
            letter-spacing: 4px;
            margin-bottom: 0;
        }

        .cert-sub {
            font-size: 16px;
            letter-spacing: 8px;
            text-transform: uppercase;
            color: var(--dms-red);
            margin-bottom: 30px;
            font-weight: 600;
        }

        .trainee-name {
            font-family: 'Great Vibes', cursive;
            font-size: 60px;
            color: var(--sidebar-bg);
            margin: 20px 0;
            border-bottom: 1px solid #ddd;
            display: inline-block;
            padding: 0 40px;
        }

        .cert-body {
            font-size: 18px;
            line-height: 1.6;
            color: #444;
            margin: 20px 40px;
        }

        .module-highlight {
            font-weight: 700;
            color: var(--dms-red);
        }

        /* Footer & Stamp */
        .cert-footer {
            margin-top: 50px;
            display: flex;
            justify-content: space-between;
            padding: 0 40px;
        }

        .sig-box {
            border-top: 2px solid #333;
            width: 180px;
            padding-top: 10px;
            font-size: 13px;
        }

        .stamp-watermark {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%) rotate(-12deg);
            font-family: 'Cinzel', serif;
            font-size: 45px;
            color: var(--dms-red);
            opacity: 0.1;
            border: 6px double var(--dms-red);
            padding: 5px 20px;
            pointer-events: none;
        }

        /* Print Controls */
        .action-bar {
            width: 850px;
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
        }

        @media print {
            .sidebar, .action-bar { display: none; }
            .main-content { margin-left: 0; padding: 0; }
            body { background: white; }
            .certificate-wrapper { box-shadow: none; border: 15px solid #1e2125; }
        }
    </style>
</head>
<body>

    <div class="sidebar shadow no-print">
        <div class="sidebar-brand">
            DMS <span style="color: var(--dms-red)">TRAINEE</span>
        </div>
        <div class="nav flex-column">
            <a href="${pageContext.request.contextPath}/TraineeDashboardServlet" class="nav-link">
                <i class="fas fa-book-reader"></i> My Modules
            </a>
            <a href="${pageContext.request.contextPath}/views/trainee/certificates.jsp" class="nav-link active">
                <i class="fas fa-certificate"></i> Certificates
            </a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="nav-link logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <div class="main-content">
        
        <div class="action-bar no-print">
            <button onclick="window.print()" class="btn btn-dark shadow-sm">
                <i class="fas fa-print me-2"></i> Print Certificate
            </button>
        </div>

        <div class="certificate-wrapper">
            <div class="inner-border">
                <h1 class="cert-header">Certificate</h1>
                <div class="cert-sub">of Participation</div>

                <p class="cert-body">This is to certify that</p>
                
                <div class="trainee-name">
                    <%= request.getParameter("userName") != null ? request.getParameter("userName") : "Verified Trainee" %>
                </div>

                <p class="cert-body">
                    has successfully completed the professional training module <br>
                    <span class="module-highlight">"<%= request.getParameter("moduleName") != null ? request.getParameter("moduleName") : "Disaster Response" %>"</span> <br>
                    under the **Disaster Management System** curriculum.
                </p>

                <div class="stamp-watermark">DMS VERIFIED</div>

                <div class="cert-footer">
                    <div class="sig-box">
                        <strong>Project Head</strong><br>DMS Authority
                    </div>
                    <div class="sig-box">
                        <strong>Issued Date</strong><br>
                        <%= new java.text.SimpleDateFormat("dd MMM, yyyy").format(new java.util.Date()) %>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>