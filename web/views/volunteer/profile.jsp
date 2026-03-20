<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>DMS | My Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Wahi same CSS copy-paste for consistency */
        :root { --dms-red: #ff4d4d; --sidebar-bg: #1e2125; }
        body { background-color: #ffffff; font-family: 'Inter', sans-serif; }
        .sidebar { background-color: var(--sidebar-bg); min-height: 100vh; position: fixed; width: 240px; color: white; padding-top: 20px; }
        .sidebar-brand { padding: 20px 25px; font-size: 1.4rem; font-weight: bold; border-bottom: 1px solid #343a40; margin-bottom: 20px; }
        .sidebar-brand span { color: var(--dms-red); }
        .nav-link { color: #b0b0b0; padding: 15px 25px; display: flex; align-items: center; text-decoration: none; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: white; background: rgba(255, 77, 77, 0.1); border-left: 4px solid var(--dms-red); }
        .nav-link i { margin-right: 15px; width: 20px; }
        .main-content { margin-left: 240px; padding: 40px 60px; }
        .profile-card { background: #fff; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); border: 1px solid #f8f9fa; overflow: hidden; }
        .profile-header { background: #1e2125; height: 100px; }
        .profile-img-container { margin-top: -50px; }
        .profile-img { width: 100px; height: 100px; background: #fff; border: 5px solid #fff; box-shadow: 0 5px 15px rgba(0,0,0,0.1); border-radius: 50%; }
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

    <div class="main-content text-center">
        <div class="profile-card mx-auto" style="max-width: 600px;">
            <div class="profile-header"></div>
            <div class="profile-img-container">
                <img src="https://ui-avatars.com/api/?name=${sessionScope.user_name}&background=1e2125&color=fff" class="profile-img">
            </div>
            <div class="p-4">
                <h2 class="fw-bold mb-0">${sessionScope.user_name}</h2>
                <p class="text-muted fw-bold">${sessionScope.role}</p>
                <hr>
                <div class="row text-start mt-4">
                    <div class="col-6 mb-3">
                        <small class="text-muted d-block">User ID</small>
                        <span class="fw-bold">#DMS-00${sessionScope.user_id}</span>
                    </div>
                    <div class="col-6 mb-3">
                        <small class="text-muted d-block">Department</small>
                        <span class="fw-bold">Disaster Management</span>
                    </div>
                    <div class="col-6 mb-3">
                        <small class="text-muted d-block">Status</small>
                        <span class="badge bg-success">Active Personnel</span>
                    </div>
                    <div class="col-6 mb-3">
                        <small class="text-muted d-block">Access Level</small>
                        <span class="fw-bold text-danger">Field Operations</span>
                    </div>
                </div>
                <button class="btn btn-dark w-100 rounded-pill mt-4 py-2" style="background: #1e2125;">Edit Information</button>
            </div>
        </div>
    </div>
</body>
</html> 