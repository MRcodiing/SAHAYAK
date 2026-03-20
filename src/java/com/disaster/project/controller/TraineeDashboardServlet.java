package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class TraineeDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        List<Map<String, String>> moduleList = new ArrayList<>();
        
        // Database connection using your utility class
        try (Connection con = DBConnection.getConnection()) {
            
            // Fix: Updated column names to match your DB schema
            String sql = "SELECT title, required_role FROM training_modules";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Map<String, String> m = new HashMap<>();
                // mapping 'title' to 'name' so your JSP doesn't need changes
                m.put("name", rs.getString("title")); 
                // mapping 'required_role' to 'status' as a placeholder
                m.put("status", rs.getString("required_role")); 
                moduleList.add(m);
            }
            
            // Check if list is empty for debugging in console
            if(moduleList.isEmpty()) {
                System.out.println("DEBUG: No modules found in database.");
            }
            
            request.setAttribute("moduleList", moduleList);
            // Ensure this path matches your folder structure exactly
            request.getRequestDispatcher("views/trainee/trainee_dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            // Printing error to browser for quick hostel-room debugging
            response.getWriter().println("SQL Error: " + e.getMessage());
        }
    }
}