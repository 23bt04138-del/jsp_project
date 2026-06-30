package com.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String firstName       = request.getParameter("firstName")       != null ? request.getParameter("firstName").trim()         : "";
        String lastName        = request.getParameter("lastName")        != null ? request.getParameter("lastName").trim()          : "";
        String email           = request.getParameter("email")           != null ? request.getParameter("email").trim().toLowerCase(): "";
        String phone           = request.getParameter("phone")           != null ? request.getParameter("phone").trim()             : "";
        String password        = request.getParameter("password")        != null ? request.getParameter("password")                 : "";
        String confirmPassword = request.getParameter("confirmPassword") != null ? request.getParameter("confirmPassword")          : "";

        HttpSession session = request.getSession();

        if (firstName.isEmpty() || lastName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            session.setAttribute("registerError", "All required fields must be filled.");
            response.sendRedirect("register.jsp");
            return;
        }
        if (password.length() < 6) {
            session.setAttribute("registerError", "Password must be at least 6 characters.");
            response.sendRedirect("register.jsp");
            return;
        }
        if (!password.equals(confirmPassword)) {
            session.setAttribute("registerError", "Passwords do not match.");
            response.sendRedirect("register.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                String checkSql = "SELECT id FROM users WHERE email = ?";
                try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                    checkStmt.setString(1, email);
                    ResultSet rs = checkStmt.executeQuery();
                    if (rs.next()) {
                        session.setAttribute("registerError", "An account with that email already exists.");
                        response.sendRedirect("register.jsp");
                        return;
                    }
                }

                String insertSql = "INSERT INTO users (first_name, last_name, email, phone, password) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement insertStmt = conn.prepareStatement(insertSql)) {
                    insertStmt.setString(1, firstName);
                    insertStmt.setString(2, lastName);
                    insertStmt.setString(3, email);
                    insertStmt.setString(4, phone.isEmpty() ? null : phone);
                    insertStmt.setString(5, password);
                    insertStmt.executeUpdate();
                }

                session.setAttribute("username",     firstName + " " + lastName);
                session.setAttribute("userEmail",    email);
                session.setAttribute("loginSuccess", "Welcome to LUMIÈRE, " + firstName + "!");
                response.sendRedirect("lumiere-index.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("registerError", "Server error: " + e.getMessage());
            response.sendRedirect("register.jsp");
        }
    }
}