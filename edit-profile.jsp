<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="navbar.jsp" %>
<%
  if (session.getAttribute("username") == null) {
      response.sendRedirect("login.jsp"); return;
  }
  int userId = (Integer) session.getAttribute("userId");

  // Fetch current data from DB
  String dbFirstName = "", dbLastName = "", dbEmail = "", dbPhone = "";
  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/lumiere_db","root","urooz@003");
    PreparedStatement ps = conn.prepareStatement("SELECT first_name,last_name,email,phone FROM users WHERE id=?");
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
    if (rs.next()) {
      dbFirstName = rs.getString("first_name");
      dbLastName  = rs.getString("last_name");
      dbEmail     = rs.getString("email");
      dbPhone     = rs.getString("phone") != null ? rs.getString("phone") : "";
    }
    rs.close(); ps.close(); conn.close();
  } catch(Exception e) { e.printStackTrace(); }

  String profileSuccess = (String) session.getAttribute("profileSuccess");
  String profileError   = (String) session.getAttribute("profileError");
  if (profileSuccess != null) session.removeAttribute("profileSuccess");
  if (profileError   != null) session.removeAttribute("profileError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Edit Profile — LUMIÈRE</title>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    *,*::before,*::after{box-sizing:border-box;margin:0;padding:0;}
    :root{--ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;--stone:#F7F4EF;--warm:#EDE8DF;--muted:#8A8278;--border:rgba(168,131,74,0.20);--white:#FFFFFF;}
    body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);}
    .navbar{background:var(--stone);border-bottom:1px solid var(--border);position:sticky;top:0;z-index:999;}
    .nav-inner{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;padding:0 32px;height:68px;}
    .logo{font-family:'Cormorant Garamond',serif;font-size:24px;font-weight:300;letter-spacing:8px;color:var(--ink);text-decoration:none;text-transform:uppercase;}
    .logo em{color:var(--gold);font-style:normal;}
    .page-wrap{max-width:560px;margin:0 auto;padding:3rem 1rem;}
    .page-title{font-family:'Cormorant Garamond',serif;font-size:2rem;font-weight:300;color:var(--ink);margin-bottom:0.3rem;}
    .page-title em{font-style:italic;color:var(--gold);}
    .divider{width:36px;height:1px;background:var(--gold);margin:0.6rem 0 2rem;}
    .card{background:var(--white);border:1px solid var(--border);border-radius:4px;padding:2.4rem;box-shadow:0 4px 32px rgba(24,22,15,0.07);}
    .form-group{margin-bottom:1.2rem;}
    .form-group label{display:block;font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);font-weight:500;margin-bottom:6px;}
    .form-group input{width:100%;padding:0.72rem 0.9rem;border:1px solid var(--border);background:var(--stone);font-size:0.9rem;font-family:'Inter',sans-serif;color:var(--ink);outline:none;transition:border-color 0.2s;}
    .form-group input:focus{border-color:var(--gold);background:var(--white);}
    .form-row{display:grid;grid-template-columns:1fr 1fr;gap:1rem;}
    .submit-btn{width:100%;padding:0.88rem;background:var(--gold);color:var(--white);border:none;font-size:10px;font-weight:500;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:'Inter',sans-serif;transition:background 0.2s;margin-top:0.5rem;}
    .submit-btn:hover{background:var(--gold-lt);}
    .back-link{display:inline-flex;align-items:center;gap:8px;font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);text-decoration:none;margin-bottom:1.5rem;transition:color .2s;}
    .back-link:hover{color:var(--gold);}
    .alert-success{background:#f0fdf4;border:1px solid #bbf7d0;border-left:3px solid #15803d;color:#15803d;padding:0.7rem 1rem;font-size:0.85rem;margin-bottom:1rem;display:flex;align-items:center;gap:8px;}
    .alert-error{background:#fef2f2;border:1px solid #fecaca;border-left:3px solid #b33a2e;color:#b33a2e;padding:0.7rem 1rem;font-size:0.85rem;margin-bottom:1rem;display:flex;align-items:center;gap:8px;}
    body {
  font-family: 'Inter', sans-serif;
  background: var(--stone);
  color: var(--ink);
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.page-wrap {
  max-width: 560px;
  margin: 0 auto;
  padding: 3rem 1rem;
  flex: 1;  /* ← this pushes footer to bottom */
}

footer {
  background: #110e09;
  color: rgba(247,244,239,0.4);
  text-align: center;
  padding: 1.2rem;
  font-size: 0.82rem;
  margin-top: auto;  /* ← sticks to bottom */
}
  </style>
</head>
<body>


<div class="page-wrap">
  <a href="index.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>
  <h1 class="page-title">Edit <em>Profile</em></h1>
  <div class="divider"></div>

  <% if (profileSuccess != null) { %>
    <div class="alert-success"><i class="fas fa-check-circle"></i> <%= profileSuccess %></div>
  <% } %>
  <% if (profileError != null) { %>
    <div class="alert-error"><i class="fas fa-exclamation-circle"></i> <%= profileError %></div>
  <% } %>

  <div class="card">
    <form action="EditProfileServlet" method="post">
      <div class="form-row">
        <div class="form-group">
          <label>First Name *</label>
          <input type="text" name="firstName" value="<%= dbFirstName %>" required/>
        </div>
        <div class="form-group">
          <label>Last Name *</label>
          <input type="text" name="lastName" value="<%= dbLastName %>" required/>
        </div>
      </div>
      <div class="form-group">
        <label>Email Address *</label>
        <input type="email" name="email" value="<%= dbEmail %>" required/>
      </div>
      <div class="form-group">
        <label>Phone Number</label>
        <input type="tel" name="phone" value="<%= dbPhone %>" placeholder="+91 98765 43210"/>
      </div>
      <button type="submit" class="submit-btn"><i class="fas fa-save"></i> &nbsp;Save Changes</button>
    </form>
  </div>
</div>

<footer><p>&copy; 2026 <em>LUMIÈRE</em> Fine Jewellery. All rights reserved.</p></footer>
</body>
</html>