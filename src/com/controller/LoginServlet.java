package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email")    != null ? request.getParameter("email").trim().toLowerCase() : "";
        String password = request.getParameter("password") != null ? request.getParameter("password")                   : "";

        HttpSession session = request.getSession();

        if (email.isEmpty() || password.isEmpty()) {
            session.setAttribute("loginError", "Please enter both email and password.");
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                String sql = "SELECT id, first_name, last_name, password FROM users WHERE email = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, email);
                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        String storedPassword = rs.getString("password");

                        if (password.equals(storedPassword)) {
                            String firstName = rs.getString("first_name");
                            String fullName  = firstName + " " + rs.getString("last_name");
                            int    userId    = rs.getInt("id");

                            String updSql = "UPDATE users SET last_login = NOW() WHERE id = ?";
                            try (PreparedStatement updStmt = conn.prepareStatement(updSql)) {
                                updStmt.setInt(1, userId);
                                updStmt.executeUpdate();
                            }

                            session.setAttribute("userId",      userId);
                            session.setAttribute("username",    fullName);
                            session.setAttribute("userEmail",   email);
                            session.setAttribute("loginSuccess", "Welcome back, " + firstName + "!");
                            response.sendRedirect("lumiere-index.jsp");

                        } else {
                            session.setAttribute("loginError", "Incorrect email or password.");
                            response.sendRedirect("login.jsp");
                        }
                    } else {
                        session.setAttribute("loginError", "No account found with that email.");
                        response.sendRedirect("login.jsp");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("loginError", "Server error: " + e.getMessage());
            response.sendRedirect("login.jsp");
        }
    }
}