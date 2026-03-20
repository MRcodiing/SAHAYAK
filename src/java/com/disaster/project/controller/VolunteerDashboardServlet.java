package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class VolunteerDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        List<Map<String, String>> taskList = new ArrayList<>();
        
        try (Connection con = DBConnection.getConnection()) {
            // Added completion_date to the query
            String sql = "SELECT area_id, task_type, status, assigned_date, completion_date FROM volunteer_assignments";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Map<String, String> task = new HashMap<>();
                task.put("location", rs.getString("area_id")); 
                task.put("desc", rs.getString("task_type"));   
                task.put("status", rs.getString("status"));
                task.put("deadline", rs.getString("assigned_date"));
                
                // Completion Date check (Handling NULL values)
                String compDate = rs.getString("completion_date");
                task.put("completionDate", (compDate != null) ? compDate : "In Progress");
                
                taskList.add(task);
            }
            if(rs.next()) {
                request.setAttribute("alertStatus", rs.getString("alert_status"));
                request.setAttribute("volName", rs.getString("name"));
            }
            request.setAttribute("taskList", taskList);
            request.getRequestDispatcher("views/volunteer/volunteer_dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}