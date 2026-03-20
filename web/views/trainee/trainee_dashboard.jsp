<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | Trainee Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        :root {
            --dms-red: #ff4d4d;
            --sidebar-bg: #1e2125;
            --main-bg: #ffffff;
        }

        body {
            background-color: var(--main-bg);
            font-family: 'Inter', sans-serif;
            margin: 0;
        }

        /* Sidebar Styling */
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

        /* Main Content */
        .main-content {
            margin-left: 240px;
            padding: 40px 60px;
        }

        /* Stat Card & Progress */
        .stat-card {
            background: #fff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            max-width: 350px;
        }

        .progress {
            background-color: #f2f2f2;
            border-radius: 10px;
        }

        /* Table Styling */
        .module-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.04);
            margin-top: 40px;
            border: none;
        }

        .table thead th {
            background: #f8f9fa;
            border: none;
            padding: 15px 20px;
            color: #6c757d;
            font-size: 0.85rem;
            text-transform: uppercase;
        }

        .table tbody td {
            padding: 20px;
            vertical-align: middle;
            border-bottom: 1px solid #f2f2f2;
        }

        .logout-btn {
            color: var(--dms-red) !important;
            margin-top: 50px;
        }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="sidebar-brand">
            DMS <span style="color: var(--dms-red)">TRAINEE</span>
        </div>
        <div class="nav flex-column">
            <a href="${pageContext.request.contextPath}/TraineeDashboard" class="nav-link active">
                <i class="fas fa-book-reader"></i> My Modules
            </a>
            <a href="${pageContext.request.contextPath}/views/trainee/certificates.jsp" class="nav-link">
                <i class="fas fa-certificate"></i> Certificates
            </a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="nav-link logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-start mb-5">
            <div>
                <h2 class="fw-bold mb-0">Welcome, <c:out value="${sessionScope.user_name}"/>!</h2>
                <p class="text-muted">Track your training progress and upcoming modules</p>
            </div>
            <span class="badge bg-dark p-2 px-3">
                <i class="fas fa-graduation-cap me-2 text-danger"></i> <c:out value="${sessionScope.role}"/>
            </span>
        </div>

        <div class="stat-card">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h6 class="text-muted small fw-bold mb-0">COURSE COMPLETION</h6>
                <span class="fw-bold" style="color: var(--dms-red)">65%</span>
            </div>
            <div class="progress" style="height: 10px;">
                <div class="progress-bar" role="progressbar" style="width: 65%; background-color: var(--dms-red);"></div>
            </div>
        </div>

        <div class="card module-card">
            <div class="p-4 border-bottom">
                <h5 class="fw-bold mb-0 text-dark">Assigned Training Modules</h5>
            </div>
            <div class="table-responsive">
                <table class="table mb-0">
                    <thead>
                        <tr>
                            <th>Module Name</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="module" items="${moduleList}">
                            <tr>
                                <td class="fw-bold">
                                    <i class="fas fa-play-circle me-2 text-muted"></i> 
                                    <c:out value="${module.name}"/>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${module.status == 'COMPLETED'}">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2">
                                                Completed
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-info-subtle text-info border border-info-subtle px-3 py-2">
                                                In Progress
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty moduleList}">
                            <tr>
                                <td colspan="2" class="text-center py-5">
                                    <i class="fas fa-book-open d-block mb-3 text-muted" style="font-size: 2rem;"></i>
                                    <p class="text-muted mb-0">No training modules assigned yet.</p>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>