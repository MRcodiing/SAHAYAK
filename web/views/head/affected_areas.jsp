<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SAHAYAK | Affected Regions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --dms-red: #ff4d4d; --sidebar-bg: #1e2125; }
        body { background-color: #f8f9fa; font-family: 'Inter', sans-serif; margin: 0; }
        .sidebar { background-color: var(--sidebar-bg); min-height: 100vh; position: fixed; width: 240px; color: white; padding-top: 20px; z-index: 1000; }
        .sidebar-brand { padding: 20px 25px; font-size: 1.4rem; font-weight: bold; border-bottom: 1px solid #343a40; margin-bottom: 20px; }
        .nav-link { color: #b0b0b0; padding: 15px 25px; display: flex; align-items: center; text-decoration: none; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: white; background: rgba(255, 77, 77, 0.1); border-left: 4px solid var(--dms-red); }
        .main-content { margin-left: 240px; padding: 40px 60px; }
        .assignment-card { background: #fff; border-radius: 15px; box-shadow: 0 4px 20px rgba(0,0,0,0.05); border: none; }
    </style>
</head>
<body>
    <div class="sidebar shadow">
        <div class="sidebar-brand">DMS <span style="color: var(--dms-red)">HEAD</span></div>
        <div class="nav flex-column">
            <a href="DashboardServlet" class="nav-link"><i class="fas fa-home me-2"></i> Dashboard</a>
            <a href="AffectedAreasServlet" class="nav-link active"><i class="fas fa-map-marker-alt me-2"></i> Affected Areas</a>
            <a href="VolunteerManagementServlet" class="nav-link"><i class="fas fa-users me-2"></i> Volunteers</a>
            <a href="login.jsp" class="nav-link text-danger mt-5"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <c:if test="${not empty msg}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm border-0 mb-4" role="alert">
                <i class="fas fa-check-circle me-2"></i> ${msg}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold m-0">Affected Village Monitoring</h2>
            <span class="badge bg-danger p-2">Live Updates</span>
        </div>

        <div class="card assignment-card">
            <div class="table-responsive p-3">
                <table class="table table-hover align-middle mb-0">
                    <thead class="text-muted small text-uppercase">
                        <tr>
                            <th>Village Name</th>
                            <th>Population</th>
                            <th>Severity Score</th>
                            <th>Accessibility</th>
                            <th class="text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="area" items="${areaList}">
                            <tr>
                                <td class="fw-bold">${area.village}</td>
                                <td><i class="fas fa-users text-muted me-1"></i> ${area.population}</td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <div class="progress" style="height: 6px; width: 80px;">
                                            <div class="progress-bar bg-danger" style="width: ${area.score}%"></div>
                                        </div>
                                        <small class="ms-2 fw-bold">${area.score}%</small>
                                    </div>
                                </td>
                                <td><span class="badge bg-dark rounded-pill">${area.status}</span></td>
                                <td class="text-center">
                                    <div class="btn-group">
                                        <a href="AffectedAreasServlet?action=sendAlert&id=${area.id}" 
                                           class="btn btn-sm btn-warning" 
                                           title="Send Emergency Alert"
                                           onclick="return confirm('Are you sure you want to send an Emergency Notification?')">
                                            <i class="fas fa-bullhorn text-dark"></i>
                                        </a>

                                        <button type="button" class="btn btn-sm btn-outline-primary" data-bs-toggle="modal" data-bs-target="#editModal${area.id}">
                                            <i class="fas fa-edit"></i> Edit
                                        </button>
                                        
                                        </div>
                                </td>
                            </tr>

                            <div class="modal fade" id="editModal${area.id}" tabindex="-1" aria-hidden="true">
                                <div class="modal-dialog modal-dialog-centered">
                                    <div class="modal-content border-0 shadow-lg">
                                        <div class="modal-header bg-dark text-white">
                                            <h5 class="modal-title">Edit Details: ${area.village}</h5>
                                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                        </div>
                                        <form action="AffectedAreasServlet" method="POST">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" value="${area.id}">
                                            <div class="modal-body p-4">
                                                <div class="mb-3">
                                                    <label class="form-label fw-bold">Population</label>
                                                    <input type="number" name="population" class="form-control" value="${area.population}" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label fw-bold">Severity Score (%)</label>
                                                    <input type="number" name="score" class="form-control" value="${area.score}" min="0" max="100" required>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label fw-bold">Accessibility Status</label>
                                                    <select name="status" class="form-select">
                                                        <option value="Accessible" ${area.status == 'Accessible' ? 'selected' : ''}>Accessible</option>
                                                        <option value="Blocked" ${area.status == 'Blocked' ? 'selected' : ''}>Blocked</option>
                                                        <option value="Partially Blocked" ${area.status == 'Partially Blocked' ? 'selected' : ''}>Partially Blocked</option>
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                                <button type="submit" class="btn btn-primary">Save Changes</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>