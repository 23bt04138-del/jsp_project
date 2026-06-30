package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/adminlogin")
public class AdminLoginServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("admin.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // your DB stores email in the username column
        String username = request.getParameter("username") != null
                          ? request.getParameter("username").trim().toLowerCase() : "";
        String password = request.getParameter("password") != null
                          ? request.getParameter("password").trim() : "";

        HttpSession session = request.getSession();

        if (username.isEmpty() || password.isEmpty()) {
            session.setAttribute("loginError", "Please enter both username and password.");
            response.sendRedirect("admin.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                // username column in DB actually holds the email
                String sql = "SELECT id, username FROM admin_users " +
                             "WHERE LOWER(username) = ? AND password = ? AND is_active = 1";

                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, username);   // email entered in the form
                    ps.setString(2, password);

                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        int adminId = rs.getInt("id");

                        session.setAttribute("adminUser",    username);
                        session.setAttribute("adminId",      adminId);
                        session.setMaxInactiveInterval(60 * 60);
                        session.setAttribute("loginSuccess", "Welcome, Admin!");
                        response.sendRedirect("admin.jsp");

                    } else {
                        session.setAttribute("loginError", "Invalid username or password.");
                        response.sendRedirect("admin.jsp");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("loginError", "Server error: " + e.getMessage());
            response.sendRedirect("admin.jsp");
        }
    }
}