<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | Submit Report</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --dms-red: #ff4d4d; --sidebar-bg: #1e2125; }
        body { background-color: #ffffff; font-family: 'Inter', sans-serif; margin: 0; }
        .sidebar { background-color: var(--sidebar-bg); min-height: 100vh; position: fixed; width: 240px; color: white; padding-top: 20px; z-index: 1000; }
        .sidebar-brand { padding: 20px 25px; font-size: 1.4rem; font-weight: bold; border-bottom: 1px solid #343a40; margin-bottom: 20px; }
        .sidebar-brand span { color: var(--dms-red); }
        .nav-link { color: #b0b0b0; padding: 15px 25px; display: flex; align-items: center; text-decoration: none; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: white; background: rgba(255, 77, 77, 0.1); border-left: 4px solid var(--dms-red); }
        .nav-link i { margin-right: 15px; width: 20px; }
        .main-content { margin-left: 240px; padding: 40px 60px; }
        .role-badge { background: #1e2125; color: white; padding: 8px 16px; border-radius: 8px; font-weight: 700; font-size: 0.8rem; text-transform: uppercase; }
        .role-badge i { color: var(--dms-red); margin-right: 5px; }
        .form-card { background: #fff; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); border: 1px solid #f8f9fa; padding: 30px; }
        .btn-submit { background: var(--sidebar-bg); color: white; border: none; padding: 12px 30px; border-radius: 50px; font-weight: 600; transition: 0.3s; }
        .btn-submit:hover { background: #333; transform: translateY(-2px); }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="sidebar-brand">DMS <span>VOLUNTEER</span></div>
        <div class="nav flex-column">
            <a href="${pageContext.request.contextPath}/VolunteerDashboardServlet" class="nav-link">
                <i class="fas fa-list-ul"></i> My Tasks
            </a>
            <a href="${pageContext.request.contextPath}/views/volunteer/submit_report.jsp" class="nav-link active">
                <i class="fas fa-file-export"></i> Submit Report
            </a>
            <a href="${pageContext.request.contextPath}/views/volunteer/profile.jsp" class="nav-link">
                <i class="fas fa-user-circle"></i> Profile
            </a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="nav-link mt-5" style="color: var(--dms-red);">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <div class="main-content">
        <div class="header-section d-flex justify-content-between align-items-center mb-5">
            <div>
                <h1 class="fw-bold">Submit Field Report</h1>
                <p class="text-secondary">Log your operational activities and task updates</p>
            </div>
            <div class="role-badge"><i class="fas fa-shield-alt"></i> VOLUNTEER</div>
        </div>

        <div class="form-card">
            <form action="${pageContext.request.contextPath}/SubmitReportServlet" method="POST">
    <div class="row mb-4">
        <div class="col-md-4">
            <label class="form-label fw-semibold">Area ID</label>
            <input type="text" name="area_id" class="form-control py-2" placeholder="e.g. AR1, AR2" required>
        </div>
        <div class="col-md-4">
            <label class="form-label fw-semibold">Report Type</label>
            <select name="report_type" class="form-select py-2" required>
                <option value="Damage">Damage</option>
                <option value="Flood">Flood</option>
                <option value="Landslide">Landslide</option>
                <option value="Heatwave">Heatwave</option>
            </select>
        </div>
        <div class="col-md-4">
            <label class="form-label fw-semibold">Urgency Level</label>
            <select name="urgency_level" class="form-select py-2" required>
                <option value="Low">Low</option>
                <option value="Medium">Medium</option>
                <option value="High">High</option>
                <option value="Critical">Critical</option>
            </select>
        </div>
    </div>

    <div class="mb-4">
        <label class="form-label fw-semibold">Description</label>
        <textarea name="description" class="form-control" rows="4" placeholder="Describe the situation..." required></textarea>
    </div>

    <button type="submit" class="btn-submit">Submit Field Report <i class="fas fa-paper-plane ms-2"></i></button>
</form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>