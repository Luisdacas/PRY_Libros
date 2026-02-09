package com.espe.test.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public final class Db {
    private static final String URL="jdbc:mysql://localhost:3306/sisdb2026?useSSL=false&serverTimezone=UTC";
    private static final String USER="root";
    private static final String PASS="";

    private Db(){

    }

    public static Connection getConnection() throws SQLException{
        return DriverManager.getConnection(URL,USER,PASS);
    }

    public static void close(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
                System.out.println("Conexión cerrada con éxito.");
            } catch (SQLException e) {
                System.err.println("Error al intentar cerrar la conexión: " + e.getMessage());
            }
        }
    }
}