package com.disaster.project.controller;

import com.disaster.project.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

public class AffectedAreasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String id = request.getParameter("id"); // Area ID (e.g., AR1)
        List<Map<String, String>> areaList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            
            // --- 🚨 1. ALERT LOGIC (Notify Volunteers) ---
            if ("sendAlert".equals(action) && id != null) {
                String sql = "UPDATE volunteers SET alert_status = 'NOTIFIED' WHERE area_id = ?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, id);
                    int rows = ps.executeUpdate();
                    request.setAttribute("msg", rows > 0 ? "Alert Success! " + rows + " Volunteers notified." : "Alert triggered, but no volunteers found in this area.");
                }
            }

            // --- 🗑️ 2. DELETE LOGIC (Handles FK Constraint Error) ---
            if ("delete".equals(action) && id != null) {
                con.setAutoCommit(false); // Transaction start taaki dono delete ek saath ho
                try {
                    // Pehle 'alerts' table se dependencies delete karo (FK fix)
                    String deleteAlerts = "DELETE FROM alerts WHERE area_id = ?";
                    PreparedStatement ps1 = con.prepareStatement(deleteAlerts);
                    ps1.setString(1, id);
                    ps1.executeUpdate();

                    // Phir main 'affected_areas' table se delete karo
                    String deleteArea = "DELETE FROM affected_areas WHERE area_id = ?";
                    PreparedStatement ps2 = con.prepareStatement(deleteArea);
                    ps2.setString(1, id);
                    ps2.executeUpdate();

                    con.commit(); // Save changes
                    request.setAttribute("msg", "Area and linked records removed successfully.");
                } catch (Exception e) {
                    con.rollback(); // Error aaye toh cancel karo
                    e.printStackTrace();
                    request.setAttribute("msg", "Delete Failed: " + e.getMessage());
                } finally {
                    con.setAutoCommit(true);
                }
            }

            // --- 📋 3. FETCH AREAS LOGIC ---
            String fetchSql = "SELECT * FROM affected_areas";
            ResultSet rs = con.prepareStatement(fetchSql).executeQuery();
            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                // Key 'id' rakhna taaki JSP mein ${area.id} kaam kare
                row.put("id", rs.getString("area_id")); 
                row.put("village", rs.getString("village_name"));
                row.put("population", rs.getString("population"));
                row.put("score", rs.getString("severity_score"));
                row.put("status", rs.getString("accessibility_status"));
                areaList.add(row);
            }
            
            request.setAttribute("areaList", areaList);
            request.getRequestDispatcher("views/head/affected_areas.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("DB Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // --- ✏️ 4. UPDATE LOGIC (From Edit Modal) ---
        String action = request.getParameter("action");
        if ("update".equals(action)) {
            try (Connection con = DBConnection.getConnection()) {
                String sql = "UPDATE affected_areas SET population=?, severity_score=?, accessibility_status=? WHERE area_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, request.getParameter("population"));
                ps.setString(2, request.getParameter("score"));
                ps.setString(3, request.getParameter("status"));
                ps.setString(4, request.getParameter("id"));
                ps.executeUpdate();
                response.sendRedirect("AffectedAreasServlet?msg=UpdateSuccess");
            } catch (Exception e) { 
                e.printStackTrace(); 
                response.sendRedirect("AffectedAreasServlet?msg=UpdateError");
            }
        }
    }
}