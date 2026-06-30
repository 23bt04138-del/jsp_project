<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register - LUMIÈRE Fine Jewellery</title>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    :root {
      --ink:#18160F; --gold:#A8834A; --gold-lt:#C9A96E;
      --stone:#F7F4EF; --warm:#EDE8DF; --muted:#8A8278;
      --border:rgba(168,131,74,0.20); --white:#FFFFFF;
    }
    body { font-family:'Inter',sans-serif; background:var(--stone); color:var(--ink); }
    .navbar { background:var(--stone); border-bottom:1px solid var(--border); position:sticky; top:0; z-index:999; }
    .nav-inner { max-width:1100px; margin:0 auto; display:flex; align-items:center; justify-content:space-between; padding:0 32px; height:68px; }
    .logo { font-family:'Cormorant Garamond',serif; font-size:24px; font-weight:300; letter-spacing:8px; color:var(--ink); text-decoration:none; text-transform:uppercase; }
    .logo em { color:var(--gold); font-style:normal; }
    .nav-auth-link { font-size:11px; letter-spacing:1.5px; text-transform:uppercase; color:var(--ink); text-decoration:none; }
    .nav-auth-link:hover { color:var(--gold); }
    .auth-wrap { min-height:calc(100vh - 68px - 56px); display:flex; align-items:center; justify-content:center; padding:3rem 1rem; }
    .auth-card { background:var(--white); border:1px solid var(--border); border-radius:4px; padding:2.8rem 2.4rem; width:100%; max-width:480px; box-shadow:0 4px 32px rgba(24,22,15,0.07); }
    .auth-logo { text-align:center; margin-bottom:1.4rem; }
    .auth-logo .brand { font-family:'Cormorant Garamond',serif; font-size:1.6rem; font-weight:300; letter-spacing:8px; color:var(--ink); text-transform:uppercase; }
    .auth-logo .brand em { color:var(--gold); font-style:normal; }
    .auth-card h2 { font-family:'Cormorant Garamond',serif; font-size:1.75rem; font-weight:300; color:var(--ink); text-align:center; margin-bottom:0.3rem; }
    .auth-card h2 em { font-style:italic; color:var(--gold); }
    .auth-divider { width:36px; height:1px; background:var(--gold); margin:0.6rem auto 0.5rem; }
    .auth-sub { text-align:center; color:var(--muted); font-size:0.84rem; margin-bottom:1.8rem; line-height:1.6; }
    .form-row { display:grid; grid-template-columns:1fr 1fr; gap:0.8rem; }
    @media(max-width:480px){ .form-row{ grid-template-columns:1fr; } }
    .form-group { margin-bottom:1rem; }
    .form-group label { display:block; font-size:10px; letter-spacing:2px; text-transform:uppercase; color:var(--muted); font-weight:500; margin-bottom:6px; }
    .form-group input { width:100%; padding:0.72rem 0.9rem; border:1px solid var(--border); background:var(--stone); font-size:0.9rem; font-family:'Inter',sans-serif; color:var(--ink); outline:none; transition:border-color 0.2s; }
    .form-group input:focus { border-color:var(--gold); background:var(--white); }
    .req { color:#b33a2e; }
    .submit-btn { width:100%; padding:0.88rem; background:var(--gold); color:var(--white); border:none; font-size:10px; font-weight:500; letter-spacing:2.5px; text-transform:uppercase; cursor:pointer; font-family:'Inter',sans-serif; transition:background 0.2s; margin-top:0.4rem; }
    .submit-btn:hover { background:var(--gold-lt); }
    .auth-footer { text-align:center; margin-top:1.3rem; font-size:0.85rem; color:var(--muted); }
    .auth-footer a { color:var(--gold); text-decoration:none; font-weight:500; }
    .auth-footer a:hover { text-decoration:underline; }
    .alert-error { background:#fef2f2; border:1px solid #fecaca; border-left:3px solid #b33a2e; color:#b33a2e; padding:0.7rem 1rem; font-size:0.85rem; margin-bottom:1rem; display:flex; align-items:center; gap:8px; }
    .alert-success { background:#f0fdf4; border:1px solid #bbf7d0; border-left:3px solid #15803d; color:#15803d; padding:0.7rem 1rem; font-size:0.85rem; margin-bottom:1rem; display:flex; align-items:center; gap:8px; }
    footer { background:#110e09; color:rgba(247,244,239,0.4); text-align:center; padding:1.2rem; font-size:0.82rem; }
    footer em { color:var(--gold); font-style:normal; }
  </style>
</head>
<body>
<nav class="navbar">
  <div class="nav-inner">
    <a href="index.jsp" class="logo">LUMIÈRE<em>.</em></a>
    <a href="login.jsp" class="nav-auth-link">Already a member? Sign In →</a>
  </div>
</nav>
<div class="auth-wrap">
  <div class="auth-card">
    <div class="auth-logo"><span class="brand">LUMIÈRE<em>.</em></span></div>
    <h2>Create <em>Account</em></h2>
    <div class="auth-divider"></div>
    <p class="auth-sub">Join Lumière for exclusive access, wishlist &amp; order tracking.</p>

    <%
      String regError   = (String) session.getAttribute("registerError");
      String regSuccess = (String) session.getAttribute("registerSuccess");
      if (regError != null) { session.removeAttribute("registerError"); %>
      <div class="alert-error"><i class="fas fa-exclamation-circle"></i> <%= regError %></div>
    <% } %>
    <% if (regSuccess != null) { session.removeAttribute("registerSuccess"); %>
      <div class="alert-success"><i class="fas fa-check-circle"></i> <%= regSuccess %></div>
    <% } %>

    <form action="RegisterServlet" method="post">
      <div class="form-row">
        <div class="form-group">
          <label>First Name <span class="req">*</span></label>
          <input type="text" name="firstName" placeholder="Priya" required autofocus/>
        </div>
        <div class="form-group">
          <label>Last Name <span class="req">*</span></label>
          <input type="text" name="lastName" placeholder="Shah" required/>
        </div>
      </div>
      <div class="form-group">
        <label>Email Address <span class="req">*</span></label>
        <input type="email" name="email" placeholder="priya@example.com" required/>
      </div>
      <div class="form-group">
        <label>Phone Number</label>
        <input type="tel" name="phone" placeholder="+91 98765 43210"/>
      </div>
      <div class="form-group">
        <label>Password <span class="req">*</span></label>
        <input type="password" name="password" placeholder="Min. 6 characters" required minlength="6"/>
      </div>
      <div class="form-group">
        <label>Confirm Password <span class="req">*</span></label>
        <input type="password" name="confirmPassword" placeholder="Re-enter password" required/>
      </div>
      <button type="submit" class="submit-btn">Create My Account</button>
    </form>
    <p class="auth-footer">Already have an account? <a href="login.jsp">Sign in here</a></p>
  </div>
</div>
<footer><p>&copy; 2026 <em>LUMIÈRE</em> Fine Jewellery. All rights reserved.</p></footer>
</body>
</html>