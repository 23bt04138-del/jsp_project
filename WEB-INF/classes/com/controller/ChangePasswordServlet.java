package com.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp"); return;
        }

        int    userId      = (Integer) session.getAttribute("userId");
        String oldPassword = request.getParameter("oldPassword")     != null ? request.getParameter("oldPassword")     : "";
        String newPassword = request.getParameter("newPassword")     != null ? request.getParameter("newPassword")     : "";
        String confirmPw   = request.getParameter("confirmPassword") != null ? request.getParameter("confirmPassword") : "";

        // Validation
        if (oldPassword.isEmpty() || newPassword.isEmpty() || confirmPw.isEmpty()) {
            session.setAttribute("pwError", "All fields are required.");
            response.sendRedirect("change-password.jsp"); return;
        }
        if (newPassword.length() < 6) {
            session.setAttribute("pwError", "New password must be at least 6 characters.");
            response.sendRedirect("change-password.jsp"); return;
        }
        if (!newPassword.equals(confirmPw)) {
            session.setAttribute("pwError", "New passwords do not match.");
            response.sendRedirect("change-password.jsp"); return;
        }
        if (newPassword.equals(oldPassword)) {
            session.setAttribute("pwError", "New password must be different from your current password.");
            response.sendRedirect("change-password.jsp"); return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                // Verify old password
                String checkSql = "SELECT password FROM users WHERE id = ?";
                try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                    checkPs.setInt(1, userId);
                    ResultSet rs = checkPs.executeQuery();
                    if (rs.next()) {
                        String storedPw = rs.getString("password");
                        if (!oldPassword.equals(storedPw)) {
                            session.setAttribute("pwError", "Current password is incorrect.");
                            response.sendRedirect("change-password.jsp"); return;
                        }
                    }
                }

                // Update password
                String updateSql = "UPDATE users SET password = ? WHERE id = ?";
                try (PreparedStatement updatePs = conn.prepareStatement(updateSql)) {
                    updatePs.setString(1, newPassword);
                    updatePs.setInt(2, userId);
                    updatePs.executeUpdate();
                }

                session.setAttribute("pwSuccess", "Password changed successfully!");
                response.sendRedirect("change-password.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("pwError", "Server error: " + e.getMessage());
            response.sendRedirect("change-password.jsp");
        }
    }
}