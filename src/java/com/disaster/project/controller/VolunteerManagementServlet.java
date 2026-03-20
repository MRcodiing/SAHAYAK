package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet; // Add kiya
import jakarta.servlet.http.*;

// Mapping fix: web.xml ki jagah Annotation use karle, easy rahega
public class VolunteerManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String volId = request.getParameter("id");

        try (Connection con = DBConnection.getConnection()) {
            
            // --- 1. DELETE LOGIC ---
            if ("delete".equals(action) && volId != null) {
                // Database column 'volunteer_id' use kar rahe hain
                String deleteSql = "DELETE FROM volunteers WHERE volunteer_id = ?";
                PreparedStatement ps = con.prepareStatement(deleteSql);
                ps.setString(1, volId);
                ps.executeUpdate();
                
                // Redirect seedha servlet par taaki list refresh ho jaye
                response.sendRedirect("VolunteerManagement");
                return; 
            }

            // --- 2. FETCH DATA ---
            List<Map<String, Object>> volunteers = new ArrayList<>();
            // Exact columns from your screenshot
            String sql = "SELECT volunteer_id, full_name, verification_status FROM volunteers ORDER BY volunteer_id DESC";
            
            PreparedStatement psFetch = con.prepareStatement(sql);
            ResultSet rs = psFetch.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> v = new HashMap<>();
                v.put("id", rs.getString("volunteer_id"));
                v.put("name", rs.getString("full_name"));
                v.put("status", rs.getString("verification_status"));
                
                // Progress simulation logic based on status
                String status = rs.getString("verification_status");
                v.put("progress", "Verified".equalsIgnoreCase(status) ? 100 : ("Pending".equalsIgnoreCase(status) ? 50 : 25));
                
                volunteers.add(v);
            }
            
            request.setAttribute("volunteers", volunteers);
            // Folder structure check kar lena: views/head/volunteers.jsp
            request.getRequestDispatcher("views/head/volunteers.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String fullName = request.getParameter("full_name");
        String volId = request.getParameter("volunteer_id");

        // Simple validation
        if (fullName == null || volId == null || fullName.trim().isEmpty()) {
            response.sendRedirect("VolunteerManagement?error=missing_fields");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            // New entry humesha 'Pending' se start hogi
            String sql = "INSERT INTO volunteers (volunteer_id, full_name, verification_status) VALUES (?, ?, 'Pending')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, volId);
            ps.setString(2, fullName);
            
            ps.executeUpdate();
            response.sendRedirect("VolunteerManagement?msg=Volunteer Added Successfully");
        } catch (Exception e) {
            e.printStackTrace();
            // Agar ID duplicate hui toh error handle karega
            response.sendRedirect("VolunteerManagement?error=DuplicateID");
        }
    }
}