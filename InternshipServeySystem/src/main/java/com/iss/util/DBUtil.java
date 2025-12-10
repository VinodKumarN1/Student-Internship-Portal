package com.iss.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/j2ee_portfolio";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "Elonmusk@2050";
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");//step 1
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Error loading MySQL JDBC Driver", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
    }
}