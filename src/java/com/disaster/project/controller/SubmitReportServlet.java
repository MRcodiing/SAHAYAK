package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class SubmitReportServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String areaId = request.getParameter("area_id");
        String reportType = request.getParameter("report_type");
        String description = request.getParameter("description");
        String urgency = request.getParameter("urgency_level");

        // reporter_name removed
        String sql = "INSERT INTO field_reports (area_id, report_type, description, urgency_level, report_date, verified) VALUES (?, ?, ?, ?, NOW(), 0)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, areaId);
            ps.setString(2, reportType);
            ps.setString(3, description);
            ps.setString(4, urgency);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect(request.getContextPath() + "/VolunteerDashboardServlet");
            } else {
                response.getWriter().println("Insert Failed");
            }

        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        }
    }
}