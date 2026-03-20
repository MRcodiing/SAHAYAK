package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class NotifyVolunteerServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String volId = request.getParameter("volId"); // Admin page se ID aayegi

        try (Connection con = DBConnection.getConnection()) {
            // Status ko 'NOTIFIED' set karo
            String sql = "UPDATE volunteers SET alert_status = 'NOTIFIED' WHERE volunteer_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, volId);
            ps.executeUpdate();

            // Wapas admin page par bhej do
            response.sendRedirect("AdminDashboard.jsp?msg=Volunteer Notified");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}