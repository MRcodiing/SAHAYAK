//package com.disaster.project.controller;
//
//import java.io.IOException;
//import java.io.PrintWriter;
//import java.sql.Connection;
//import java.sql.PreparedStatement;
//import java.sql.ResultSet;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//import com.disaster.project.util.DBConnection;
//
//public class LoginServlet extends HttpServlet {
//    private static final long serialVersionUID = 1L;
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        
//        response.setContentType("text/html");
//        PrintWriter out = response.getWriter();
//
//        // 1. Inputs fetch karke turant trim karo
//        String email = request.getParameter("email").trim();
//        String pass = request.getParameter("password").trim();
//        String role = request.getParameter("role").trim();
//
//        Connection con = null;
//        PreparedStatement ps = null;
//        ResultSet rs = null;
//
//        try {
//            
//            con = DBConnection.getConnection();
//            
//            // 2. SQL Query mein TRIM use karo taaki DB ke extra spaces hat jaye
//            String query = "SELECT * FROM users WHERE TRIM(email)=? AND TRIM(password)=? AND TRIM(role)=?";
//            ps = con.prepareStatement(query);
//            ps.setString(1, email);
//            ps.setString(2, pass);
//            ps.setString(3, role);
//
//            rs = ps.executeQuery();
//            
//
//            if (rs.next()) {
//                // Login Success!
//                HttpSession session = request.getSession();
//                session.setAttribute("user_name", rs.getString("name"));
//                session.setAttribute("role", rs.getString("role"));
//
//                // Redirect logic as per your folder structure
//                if ("HEAD".equalsIgnoreCase(role)) {
//                    response.sendRedirect("DashboardServlet");
//                } else if ("VOLUNTEER".equalsIgnoreCase(role)) {
//                    response.sendRedirect("VolunteerDashboardServlet");
//                } else {
//                    response.sendRedirect("TraineeDashboardServlet");
//                }
//            } else {
//                // 3. Match Fail hone par browser alert
//                out.println("<script type='text/javascript'>");
//                out.println("alert('Invalid Email, Password or Role! Check DB values.');");
//                out.println("location='login.jsp';");
//                out.println("</script>");
//            }
//        } catch (Exception e) {
//            out.println("Error: " + e.getMessage());
//            e.printStackTrace();
//        } finally {
//            // Resource cleanup code here
//        }
//    }
//}
package com.disaster.project.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.disaster.project.util.DBConnection;

public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email").trim();
        String pass = request.getParameter("password").trim();
        String role = request.getParameter("role").trim();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();
            
            // SQL Query
            String query = "SELECT * FROM users WHERE TRIM(email)=? AND TRIM(password)=? AND TRIM(role)=?";
            ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, pass);
            ps.setString(3, role);

            rs = ps.executeQuery();

            if (rs.next()) {
                // Login Success!
                HttpSession session = request.getSession();
                
                // ******* YE RAHI FIXING *******
                // Database se 'user_id' nikal kar session mein set karna zaroori hai
                session.setAttribute("userId", rs.getInt("user_id")); 
                session.setAttribute("user_name", rs.getString("name"));
                session.setAttribute("role", rs.getString("role"));
                // ******************************

                if ("HEAD".equalsIgnoreCase(role)) {
                    response.sendRedirect("DashboardServlet");
                } else if ("VOLUNTEER".equalsIgnoreCase(role)) {
                    response.sendRedirect("VolunteerDashboardServlet");
                } else {
                    // Trainee ke liye redirect
                    response.sendRedirect("TraineeDashboardServlet");
                }
            } else {
                out.println("<script type='text/javascript'>");
                out.println("alert('Invalid Email, Password or Role!');");
                out.println("location='login.jsp';");
                out.println("</script>");
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try { if(rs != null) rs.close(); if(ps != null) ps.close(); if(con != null) con.close(); } catch(Exception e) {}
        }
    }
}