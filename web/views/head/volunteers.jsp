<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | Volunteer Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --sidebar-bg: #1a1c1e; --active-red: #ff4d4d; }
        body { background-color: #fcfcfc; display: flex; font-family: 'Segoe UI', sans-serif; min-height: 100vh; margin:0; }
        
        .sidebar { width: 280px; background: var(--sidebar-bg); color: white; height: 100vh; position: fixed; }
        .sidebar-brand { padding: 40px 30px; font-size: 24px; font-weight: 800; }
        .sidebar-brand span { color: var(--active-red); }
        .nav-link { color: #adb5bd; padding: 18px 30px; border-left: 4px solid transparent; text-decoration: none; display: block; }
        .nav-link.active { background: #2d2f31; color: white; border-left-color: var(--active-red); }

        .main-content { margin-left: 280px; flex-grow: 1; padding: 50px; }
        .mgmt-card { background: white; border-radius: 20px; padding: 35px; box-shadow: 0 10px 30px rgba(0,0,0,0.02); }
        
        .progress { height: 8px; border-radius: 10px; background-color: #f0f0f0; width: 120px; }
        .progress-bar { background-color: var(--active-red); }
        
        .status-tag { padding: 6px 12px; border-radius: 6px; font-size: 11px; font-weight: 800; text-transform: uppercase; }
        .tag-ready { background: #e6fffa; color: #38b2ac; }
        .tag-training { background: #fff5f5; color: #e53e3e; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand">SAHAYAK <span>HEAD</span></div>
        <a href="DashboardServlet" class="nav-link"><i class="fas fa-home me-2"></i> Dashboard</a>
        <a href="AffectedAreasServlet" class="nav-link"><i class="fas fa-map-marker-alt me-2"></i> Affected Areas</a>
        <a href="#" class="nav-link active"><i class="fas fa-users me-2"></i> Volunteers</a>
        <a href="login.jsp" class="nav-link mt-auto text-danger"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-5">
            <h1 class="fw-bold">Volunteer Management</h1>
            <button class="btn btn-danger rounded-pill px-4 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="fas fa-plus me-2"></i> Add New Volunteer
            </button>
        </div>

        <div class="mgmt-card">
            <table class="table align-middle">
                <thead class="text-muted small">
                    <tr>
                        <th class="border-0">ID</th>
                        <th class="border-0">VOLUNTEER NAME</th>
                        <th class="border-0">TRAINING PROGRESS</th>
                        <th class="border-0">STATUS</th>
                        <%-- Actions column header removed --%>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="vol" items="${volunteers}">
                        <tr>
                            <td class="text-muted">#${vol.id}</td>
                            <td class="fw-bold text-dark">${vol.name}</td>
                            <td>
                                <div class="d-flex align-items-center">
                                    <div class="progress me-2">
                                        <div class="progress-bar" style="width: ${vol.progress}%"></div>
                                    </div>
                                    <small class="text-muted">${vol.progress}%</small>
                                </div>
                            </td>
                            <td>
                                <span class="status-tag ${vol.status == 'Verified' ? 'tag-ready' : 'tag-training'}">
                                    ${vol.status}
                                </span>
                            </td>
                            <%-- Actions cell removed --%>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <div class="modal fade" id="addModal" tabindex="-1">
        <div class="modal-dialog">
            <form action="VolunteerManagementServlet" method="POST" class="modal-content border-0 shadow-lg">
                <div class="modal-header bg-dark text-white">
                    <h5 class="modal-title">Add Volunteer</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Volunteer ID</label>
                        <input type="text" name="volunteer_id" class="form-control" placeholder="e.g. VOL101" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Full Name</label>
                        <input type="text" name="full_name" class="form-control" placeholder="Enter name" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-danger px-4">Save Volunteer</button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>