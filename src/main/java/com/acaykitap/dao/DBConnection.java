package com.acaykitap.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/acaykitap?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Europe/Istanbul";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "3455";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USERNAME, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver bulunamadı!", e);
        }
    }
}