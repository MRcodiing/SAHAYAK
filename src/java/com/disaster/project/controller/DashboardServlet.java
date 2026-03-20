package com.disaster.project.controller;

import com.disaster.project.model.Event;
import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        // 1. Session Safety Check
        if (session == null || session.getAttribute("user_name") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        List<Event> eventList = new ArrayList<>();

        // 2. Database Fetching
        try (Connection con = DBConnection.getConnection()) {
            // Agar HEAD hai toh saara data dikhao, warna role-specific filter lagao
            String sql = "SELECT * FROM disaster_events  ORDER BY event_id ASC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
    eventList.add(new Event(
        rs.getString("event_id"),       // EVT1
        rs.getString("event_name"),     // Cyclone Biparjoy
        rs.getString("event_type"),     // Cyclone
        rs.getString("start_date"),     
        rs.getString("end_date"),       
        rs.getString("severity"),       // "High" fetch hoga
        rs.getString("affected_region") // "Gujarat Coast" fetch hoga
    ));
}
        } catch (Exception e) {
            e.printStackTrace();
        }
// 3. Data Set Karo
        request.setAttribute("eventList", eventList);
        

        // 4. Role-Based Dashboard Management (YAHI SE MANAGE HOGA)
        if ("HEAD".equals(role)) {
            request.getRequestDispatcher("views/head/head_dashboard.jsp").forward(request, response);
        } else if ("TRAINEE".equals(role)) {
            request.getRequestDispatcher("views/trainee/trainee_dashboard.jsp").forward(request, response);
        } else if ("VOLUNTEER".equals(role)) {
            request.getRequestDispatcher("views/volunteer/volunteer_dashboard.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}