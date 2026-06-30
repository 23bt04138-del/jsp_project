package com.controller;
 
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.sql.*;
 
@WebServlet("/SaveProductServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize       = 5  * 1024 * 1024,
    maxRequestSize    = 10 * 1024 * 1024
)
public class SaveProductServlet extends HttpServlet {
 
    private static final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "urooz@003";
 
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
 
        request.setCharacterEncoding("UTF-8");
 
        String editId      = request.getParameter("editProductId") != null ? request.getParameter("editProductId").trim() : "";
        String name        = request.getParameter("fName")         != null ? request.getParameter("fName").trim()         : "";
        String brand       = request.getParameter("fBrand")        != null ? request.getParameter("fBrand").trim()        : "";
        String category    = request.getParameter("fCategory")     != null ? request.getParameter("fCategory").trim()     : "";
        String attr        = request.getParameter("fAttr")         != null ? request.getParameter("fAttr").trim()         : "";
        String badge       = request.getParameter("fBadge")        != null ? request.getParameter("fBadge").trim()        : "";
        String priceStr    = request.getParameter("fPrice")        != null ? request.getParameter("fPrice").trim()        : "";
        String origStr     = request.getParameter("fOriginal")     != null ? request.getParameter("fOriginal").trim()     : "";
        String stockStr    = request.getParameter("fStock")        != null ? request.getParameter("fStock").trim()        : "10";
        String description = request.getParameter("fDesc")         != null ? request.getParameter("fDesc").trim()         : "";
        int    isActive    = request.getParameter("fActive")    != null ? 1 : 0;
        int    isFeatured  = request.getParameter("fFeatured")  != null ? 1 : 0;
        int    isNewIn     = request.getParameter("fNewIn")     != null ? 1 : 0;
 
        HttpSession session = request.getSession();
 
        // ── Validation ────────────────────────────────────────────────────
        if (name.isEmpty() || category.isEmpty() || priceStr.isEmpty()) {
            session.setAttribute("productError", "Please fill all required fields.");
            response.sendRedirect("admin.jsp");
            return;
        }
 
        double price         = Double.parseDouble(priceStr);
        Double originalPrice = !origStr.isEmpty() ? Double.parseDouble(origStr) : null;
        int    stock         = !stockStr.isEmpty() ? Integer.parseInt(stockStr) : 10;
 
        // ── Image Upload ──────────────────────────────────────────────────
        String imageUrl = "";
        Part   filePart = request.getPart("imgFile");
 
        if (filePart != null && filePart.getSize() > 0) {
            String fileName   = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uniqueName = System.currentTimeMillis() + "_" + fileName;
            String uploadPath = getServletContext().getRealPath("") + File.separator + "product-images";
 
            File uploadFolder = new File(uploadPath);
            if (!uploadFolder.exists()) uploadFolder.mkdirs();
 
            try (InputStream input = filePart.getInputStream()) {
                Files.copy(input, Paths.get(uploadPath, uniqueName), StandardCopyOption.REPLACE_EXISTING);
            }
 
            imageUrl = "product-images/" + uniqueName;
        }
 
        // ── DB Insert / Update ────────────────────────────────────────────
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
 
                if (!editId.isEmpty()) {
                    // ── UPDATE ────────────────────────────────────────────
                    String sql;
                    if (!imageUrl.isEmpty()) {
                        sql = "UPDATE products SET name=?, brand=?, category=?, attr=?, badge=?, " +
                              "price=?, original_price=?, stock=?, description=?, image_url=?, " +
                              "is_active=?, is_featured=?, is_new_in=? WHERE id=?";
                    } else {
                        sql = "UPDATE products SET name=?, brand=?, category=?, attr=?, badge=?, " +
                              "price=?, original_price=?, stock=?, description=?, " +
                              "is_active=?, is_featured=?, is_new_in=? WHERE id=?";
                    }
 
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        int i = 1;
                        ps.setString(i++, name);
                        ps.setString(i++, brand);
                        ps.setString(i++, category);
                        ps.setString(i++, attr);
                        ps.setString(i++, badge);
                        ps.setDouble(i++, price);
                        if (originalPrice != null) ps.setDouble(i++, originalPrice);
                        else                        ps.setNull(i++, Types.DECIMAL);
                        ps.setInt(i++,    stock);
                        ps.setString(i++, description);
                        if (!imageUrl.isEmpty()) ps.setString(i++, imageUrl);
                        ps.setInt(i++, isActive);
                        ps.setInt(i++, isFeatured);
                        ps.setInt(i++, isNewIn);
                        ps.setInt(i++, Integer.parseInt(editId));
                        ps.executeUpdate();
                    }
 
                    session.setAttribute("productSuccess", "Product updated successfully.");
                    response.sendRedirect("admin.jsp");
 
                } else {
                    // ── INSERT ────────────────────────────────────────────
                    String sql = "INSERT INTO products " +
                                 "(name, brand, category, attr, badge, price, original_price, " +
                                 " stock, description, image_url, is_active, is_featured, is_new_in) " +
                                 "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
 
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setString(1,  name);
                        ps.setString(2,  brand);
                        ps.setString(3,  category);
                        ps.setString(4,  attr);
                        ps.setString(5,  badge);
                        ps.setDouble(6,  price);
                        if (originalPrice != null) ps.setDouble(7, originalPrice);
                        else                        ps.setNull(7, Types.DECIMAL);
                        ps.setInt(8,     stock);
                        ps.setString(9,  description);
                        ps.setString(10, imageUrl);
                        ps.setInt(11,    isActive);
                        ps.setInt(12,    isFeatured);
                        ps.setInt(13,    isNewIn);
                        ps.executeUpdate();
                    }
 
                    session.setAttribute("productSuccess", "Product added successfully.");
                    response.sendRedirect("admin.jsp");
                }
            }
 
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("productError", "Server error: " + e.getMessage());
            response.sendRedirect("admin.jsp");
        }
    }
}