package com.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EditProfileServlet")
public class EditProfileServlet extends HttpServlet {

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

        int    userId    = (Integer) session.getAttribute("userId");
        String firstName = request.getParameter("firstName") != null ? request.getParameter("firstName").trim() : "";
        String lastName  = request.getParameter("lastName")  != null ? request.getParameter("lastName").trim()  : "";
        String email     = request.getParameter("email")     != null ? request.getParameter("email").trim().toLowerCase() : "";
        String phone     = request.getParameter("phone")     != null ? request.getParameter("phone").trim()     : "";

        if (firstName.isEmpty() || lastName.isEmpty() || email.isEmpty()) {
            session.setAttribute("profileError", "First name, last name and email are required.");
            response.sendRedirect("edit-profile.jsp"); return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                // Check email not taken by another user
                String checkSql = "SELECT id FROM users WHERE email = ? AND id != ?";
                try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                    checkPs.setString(1, email);
                    checkPs.setInt(2, userId);
                    ResultSet rs = checkPs.executeQuery();
                    if (rs.next()) {
                        session.setAttribute("profileError", "That email is already used by another account.");
                        response.sendRedirect("edit-profile.jsp"); return;
                    }
                }

                // Update DB
                String sql = "UPDATE users SET first_name=?, last_name=?, email=?, phone=? WHERE id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, firstName);
                    ps.setString(2, lastName);
                    ps.setString(3, email);
                    ps.setString(4, phone.isEmpty() ? null : phone);
                    ps.setInt(5, userId);
                    ps.executeUpdate();
                }

                // Update session
                session.setAttribute("username",  firstName + " " + lastName);
                session.setAttribute("userEmail", email);
                session.setAttribute("profileSuccess", "Profile updated successfully!");
                response.sendRedirect("edit-profile.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("profileError", "Server error: " + e.getMessage());
            response.sendRedirect("edit-profile.jsp");
        }
    }
}