package com.disaster.project.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        // XAMPP default settings
        String url = "jdbc:mysql://localhost:3306/dms"; 
        String user = "root"; 
        String password = ""; 

        // 1. Load MySQL Driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        // 2. Establish and return new connection
        return DriverManager.getConnection(url, user, password);
    }
}