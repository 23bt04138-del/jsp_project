package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // ── 1. READ FORM PARAMETERS ──────────────────────────────────────────
        // Shipping
        String firstName  = getParam(request, "shipFirst");
        String lastName   = getParam(request, "shipLast");
        String email      = getParam(request, "shipEmail").toLowerCase();
        String phone      = getParam(request, "shipPhone");
        String addr1      = getParam(request, "shipAddr1");
        String addr2      = getParam(request, "shipAddr2");
        String city       = getParam(request, "shipCity");
        String state      = getParam(request, "shipState");
        String pincode    = getParam(request, "shipPin");

        // Payment
        String method     = getParam(request, "paymentMethod"); // card / upi / net / cod
        String cardNumber = getParam(request, "cardNum");       // last 4 digits stored only
        String upiId      = getParam(request, "upiId");
        String bankName   = getParam(request, "bankName");

        // Order data (sent as JSON string from JS, or individual params)
        String orderTotal    = getParam(request, "orderTotal");
        String orderSubtotal = getParam(request, "orderSubtotal");
        String orderGst      = getParam(request, "orderGst");
        String itemsJson     = getParam(request, "itemsJson"); // JSON array of cart items

        // ── 2. BASIC VALIDATION ──────────────────────────────────────────────
        if (firstName.isEmpty() || lastName.isEmpty() || email.isEmpty()
                || phone.isEmpty() || addr1.isEmpty() || city.isEmpty()
                || state.isEmpty() || pincode.isEmpty() || method.isEmpty()) {
            session.setAttribute("paymentError", "Missing required fields.");
            response.sendRedirect("addtobag.jsp");
            return;
        }

        if (!pincode.matches("\\d{6}")) {
            session.setAttribute("paymentError", "Invalid pincode.");
            response.sendRedirect("addtobag.jsp");
            return;
        }

        // ── 3. GENERATE ORDER ID ─────────────────────────────────────────────
        String orderId = "LUM-" + (100000 + (int)(Math.random() * 900000));

        // ── 4. RESOLVE USER ID (if logged in) ───────────────────────────────
        Integer userId = (Integer) session.getAttribute("userId"); // null if guest

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                // ── 5. INSERT INTO orders ────────────────────────────────────
                String orderSql =
                    "INSERT INTO orders " +
                    "(order_id, user_id, first_name, last_name, email, phone, " +
                    " addr_line1, addr_line2, city, state, pincode, " +
                    " payment_method, subtotal, gst, total, status, items_json, created_at) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'CONFIRMED', ?, NOW())";

                int newOrderPk;
                try (PreparedStatement ps = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1,  orderId);
                    if (userId != null) ps.setInt(2, userId); else ps.setNull(2, Types.INTEGER);
                    ps.setString(3,  firstName);
                    ps.setString(4,  lastName);
                    ps.setString(5,  email);
                    ps.setString(6,  phone);
                    ps.setString(7,  addr1);
                    ps.setString(8,  addr2.isEmpty() ? null : addr2);
                    ps.setString(9,  city);
                    ps.setString(10, state);
                    ps.setString(11, pincode);
                    ps.setString(12, method);
                    ps.setBigDecimal(13, parseBD(orderSubtotal));
                    ps.setBigDecimal(14, parseBD(orderGst));
                    ps.setBigDecimal(15, parseBD(orderTotal));
                    ps.setString(16, itemsJson);
                    ps.executeUpdate();

                    ResultSet keys = ps.getGeneratedKeys();
                    keys.next();
                    newOrderPk = keys.getInt(1);
                }

                // ── 6. INSERT INTO payment_details ───────────────────────────
                String paymentSql =
                    "INSERT INTO payment_details " +
                    "(order_pk, payment_method, card_last4, upi_id, bank_name, " +
                    " transaction_id, amount, payment_status, paid_at) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, 'SUCCESS', NOW())";

                String txnId     = "TXN" + System.currentTimeMillis();
                String last4     = (cardNumber.length() >= 4)
                                   ? cardNumber.replaceAll("\\s","").substring(cardNumber.replaceAll("\\s","").length() - 4)
                                   : null;

                try (PreparedStatement ps = conn.prepareStatement(paymentSql)) {
                    ps.setInt(1,    newOrderPk);
                    ps.setString(2, method);
                    ps.setString(3, "card".equals(method) ? last4 : null);
                    ps.setString(4, "upi".equals(method)  ? upiId : null);
                    ps.setString(5, "net".equals(method)  ? bankName : null);
                    ps.setString(6, txnId);
                    ps.setBigDecimal(7, parseBD(orderTotal));
                    ps.executeUpdate();
                }

                // ── 7. SET SESSION & REDIRECT TO SUCCESS ─────────────────────
                session.setAttribute("lastOrderId",    orderId);
                session.setAttribute("lastOrderTotal", orderTotal);
                session.setAttribute("paymentSuccess", "Your order " + orderId + " has been placed!");
                response.sendRedirect("addtobag.jsp?success=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("paymentError", "Payment failed: " + e.getMessage());
            response.sendRedirect("addtobag.jsp");
        }
    }

    // ── HELPERS ──────────────────────────────────────────────────────────────
    private String getParam(HttpServletRequest req, String name) {
        String val = req.getParameter(name);
        return (val != null) ? val.trim() : "";
    }

    private java.math.BigDecimal parseBD(String val) {
        try { return new java.math.BigDecimal(val); }
        catch (Exception e) { return java.math.BigDecimal.ZERO; }
    }
}
