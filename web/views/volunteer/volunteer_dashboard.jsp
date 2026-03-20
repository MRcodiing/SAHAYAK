<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | Volunteer Portal</title>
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

        /* Stat Card */
        .stat-card {
            background: #fff;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 320px;
        }

        /* Notification Aesthetic */
        .notif-bell {
            font-size: 1.3rem;
            color: #444;
            cursor: pointer;
            transition: 0.3s;
        }
        .notif-bell:hover { color: var(--dms-red); }
        
        .dropdown-menu {
            width: 320px;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-radius: 12px;
        }
        .notif-item {
            padding: 15px;
            border-bottom: 1px solid #f8f9fa;
            cursor: pointer;
            transition: 0.2s;
        }
        .notif-item:hover { background: #fffafa; }

        .bg-light-danger { background-color: #fff5f5; }
        
        /* Table Styling */
        .assignment-card {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.04);
            margin-top: 40px;
            border: none;
        }

        .status-badge {
            padding: 5px 12px;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: bold;
        }
        .status-completed { background: #d1fae5; color: #065f46; }
        .status-ongoing { background: #fef3c7; color: #92400e; }

        .logout-btn { color: var(--dms-red) !important; margin-top: 50px; }
    </style>
</head>
<body>

    <div class="sidebar shadow">
        <div class="sidebar-brand">
            DMS <span style="color: var(--dms-red)">VOLUNTEER</span>
        </div>
       <div class="nav flex-column">
    <a href="${pageContext.request.contextPath}/VolunteerDashboard" class="nav-link active">
        <i class="fas fa-tasks"></i> My Tasks
    </a>

    <a href="${pageContext.request.contextPath}/views/volunteer/submit_report.jsp" class="nav-link">
        <i class="fas fa-file-alt"></i> Submit Report
    </a>

    <a href="${pageContext.request.contextPath}/views/volunteer/profile.jsp" class="nav-link">
        <i class="fas fa-user-circle"></i> Profile
    </a>

    <a href="${pageContext.request.contextPath}/login.jsp" class="nav-link logout-btn">
        <i class="fas fa-sign-out-alt"></i> Logout
    </a>
</div>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-start mb-5">
            <div>
                <h2 class="fw-bold mb-0">Field Access: <c:out value="${sessionScope.user_name}"/></h2>
                <p class="text-muted">Welcome to your operational dashboard</p>
            </div>
            
            <div class="d-flex align-items-center">
                <div class="dropdown me-4">
                    <div class="notif-bell position-relative" id="notifMenu" data-bs-toggle="dropdown">
                        <i class="fas fa-bell"></i>
                        <c:if test="${alertStatus == 'NOTIFIED'}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-circle bg-danger p-1">
                                <span class="visually-hidden">New alert</span>
                            </span>
                        </c:if>
                    </div>
                    <ul class="dropdown-menu dropdown-menu-end p-0 shadow-lg border-0" aria-labelledby="notifMenu">
                        <li class="p-3 border-bottom bg-light rounded-top"><h6 class="mb-0 fw-bold">Notifications</h6></li>
                        <c:choose>
                            <c:when test="${alertStatus == 'NOTIFIED'}">
                                <li class="notif-item" data-bs-toggle="modal" data-bs-target="#alertModal">
                                    <div class="d-flex align-items-start">
                                        <div class="bg-light-danger text-danger p-2 rounded-circle me-3">
                                            <i class="fas fa-exclamation-triangle"></i>
                                        </div>
                                        <div>
                                            <p class="mb-1 fw-bold text-danger">Emergency Alert!</p>
                                            <p class="mb-0 small text-muted">Click to view location details.</p>
                                        </div>
                                    </div>
                                </li>
                            </c:when>
                            <c:otherwise>
                                <li class="p-4 text-center text-muted small">
                                    <i class="fas fa-check-circle fa-2x text-success mb-2"></i><br>
                                    All clear! No alerts.
                                </li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>

                <span class="badge bg-dark p-2 px-3">
                    <i class="fas fa-shield-alt me-2 text-danger"></i> <c:out value="${sessionScope.role}"/>
                </span>
            </div>
        </div>

        <c:if test="${alertStatus == 'NOTIFIED'}">
            <div class="alert alert-danger border-0 shadow-sm p-4 mb-4 d-flex align-items-center justify-content-between" style="border-radius: 15px;">
                <div class="d-flex align-items-center">
                    <div class="bg-danger text-white p-3 rounded-circle me-3 shadow pulse">
                        <i class="fas fa-bullhorn fa-lg"></i>
                    </div>
                    <div>
                        <h5 class="alert-heading fw-bold mb-1">New Assignment Triggered!</h5>
                        <p class="mb-0">Headquarters has flagged an emergency in your area.</p>
                    </div>
                </div>
                <button class="btn btn-danger btn-lg px-4 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#alertModal">View Details</button>
            </div>
        </c:if>

        <div class="stat-card">
            <div>
                <p class="text-muted small fw-bold mb-1">ACTIVE ASSIGNMENTS</p>
                <h2 class="fw-bold mb-0" style="color: var(--dms-red)">05</h2>
            </div>
            <div class="task-icon">
                <i class="fas fa-clipboard-list fa-lg"></i>
            </div>
        </div>

        <div class="card assignment-card">
            <div class="p-4 border-bottom">
                <h5 class="fw-bold mb-0 text-dark">Current Field Assignments</h5>
            </div>
            <div class="table-responsive">
                <table class="table mb-0">
                    <thead>
                        <tr>
                            <th>Location</th>
                            <th>Task Description</th>
                            <th>Status</th>
                            <th>Assigned Date</th>
                            <th>Completion Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="task" items="${taskList}">
                            <tr>
                                <td><i class="fas fa-map-pin me-2 text-danger"></i> <c:out value="${task.location}"/></td>
                                <td class="fw-bold"><c:out value="${task.desc}"/></td>
                                <td>
                                    <span class="status-badge ${task.status == 'Completed' ? 'status-completed' : 'status-ongoing'}">
                                        <c:out value="${task.status}"/>
                                    </span>
                                </td>
                                <td class="text-muted small"><c:out value="${task.deadline}"/></td>
                                <td class="text-muted small fw-bold"><c:out value="${task.completionDate}"/></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty taskList}">
                            <tr>
                                <td colspan="5" class="text-center py-5">
                                    <p class="text-muted mb-0">No active assignments assigned to you.</p>
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="modal fade" id="alertModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg" style="border-radius: 20px;">
                <div class="modal-header border-0 bg-danger text-white p-4" style="border-radius: 20px 20px 0 0;">
                    <h5 class="modal-title fw-bold"><i class="fas fa-exclamation-triangle me-2"></i> Assignment Alert</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4 text-center">
                    <div class="bg-light-danger d-inline-block p-4 rounded-circle mb-3">
                        <i class="fas fa-map-marker-alt fa-3x text-danger"></i>
                    </div>
                    <h4 class="fw-bold text-dark mb-1">Emergency at Sector-7</h4>
                    <p class="text-muted mb-4">You have been assigned to provide field support in the affected zone.</p>
                    
                    <div class="row g-3">
                        <div class="col-6">
                            <div class="p-3 bg-light rounded-3 shadow-sm">
                                <small class="text-muted d-block">Priority</small>
                                <span class="fw-bold text-danger">CRITICAL</span>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="p-3 bg-light rounded-3 shadow-sm">
                                <small class="text-muted d-block">Type</small>
                                <span class="fw-bold">Rescue Support</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0 p-4 pt-0">
                    <button type="button" class="btn btn-light fw-bold px-4" data-bs-dismiss="modal">Close</button>
                    <a href="VolunteerServlet?action=acknowledge" class="btn btn-danger fw-bold px-4 shadow-sm">Acknowledge Now</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>