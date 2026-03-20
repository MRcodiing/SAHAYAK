<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | Head Dashboard</title>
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
            overflow-x: hidden;
        }

        /* Sidebar Styling */
        .sidebar {
            background-color: var(--sidebar-bg);
            min-height: 100vh;
            position: fixed;
            width: 240px;
            color: white;
            padding-top: 20px;
        }

        .sidebar-brand {
            padding: 20px 25px;
            font-size: 1.5rem;
            font-weight: bold;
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

        .welcome-section h2 { font-weight: 800; color: #1a1a1a; }

        /* Stats Card */
        .stat-card {
            background: #fff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 300px;
        }

        .alert-icon {
            background: #ffe6e6;
            color: var(--dms-red);
            padding: 12px;
            border-radius: 10px;
        }

        /* Role Badge Button */
        .btn-role {
            background-color: var(--dms-red);
            color: white;
            border-radius: 8px;
            padding: 8px 20px;
            font-weight: bold;
            border: none;
        }

        /* Event Table Card */
        .event-card {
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
        }

        .table tbody td {
            padding: 20px;
            vertical-align: middle;
        }

        .severity-badge {
            border-radius: 8px;
            padding: 5px 12px;
            font-size: 0.8rem;
            font-weight: bold;
        }
        
        .logout-btn {
            color: var(--dms-red);
            margin-top: 50px;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand">
            DMS <span style="color: var(--dms-red)">HEAD</span>
        </div>
        <div class="mt-4">
            <a href="#" class="nav-link active"><i class="fas fa-home"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/AffectedAreasServlet" class="nav-link">
    <i class="fas fa-map-marker-alt"></i> Affected Areas
</a>
</a>
<a href="${pageContext.request.contextPath}/VolunteerManagementServlet" class="nav-link">
    <i class="fas fa-users"></i> Volunteers
</a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="nav-link logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-start mb-5">
            <div class="welcome-section">
                <h2>Welcome Back, <c:out value="${sessionScope.user_name}"/>!</h2>
                <p class="text-muted">System Monitoring & Response Dashboard</p>
            </div>
            <button class="btn btn-role">
                <i class="fas fa-user-shield me-2"></i> <c:out value="${sessionScope.role}"/>
            </button>
        </div>

        <div class="stat-card">
            <div>
                <p class="text-muted mb-1">Total Alerts</p>
                <h3 class="fw-bold mb-0">12</h3>
            </div>
            <div class="alert-icon">
                <i class="fas fa-bell fa-lg"></i>
            </div>
        </div>

        <div class="card event-card">
            <div class="p-4 border-bottom">
                <h5 class="fw-bold mb-0">Recent Disaster Events</h5>
            </div>
            <div class="table-responsive">
                <table class="table table-hover mb-0">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Type</th>
                            <th>Duration</th>
                            <th>Region</th>
                            <th>Severity</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="event" items="${eventList}">
                            <tr>
                                <td class="text-muted">#<c:out value="${event.id}"/></td>
                                <td class="fw-bold"><c:out value="${event.name}"/></td>
                                <td><c:out value="${event.type}"/></td>
                                <td class="small text-muted"><c:out value="${event.startDate}"/> to <c:out value="${event.endDate}"/></td>
                                <td><c:out value="${event.region}"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${event.severity == 'Severe'}">
                                            <span class="badge bg-danger severity-badge">Severe</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning text-dark severity-badge"><c:out value="${event.severity}"/></span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty eventList}">
                            <tr>
                                <td colspan="6" class="text-center py-5 text-muted">
                                    No active records found in Database.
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