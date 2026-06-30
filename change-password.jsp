<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  if (session.getAttribute("username") == null) {
      response.sendRedirect("login.jsp"); return;
  }
  String pwSuccess = (String) session.getAttribute("pwSuccess");
  String pwError   = (String) session.getAttribute("pwError");
  if (pwSuccess != null) session.removeAttribute("pwSuccess");
  if (pwError   != null) session.removeAttribute("pwError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Change Password — LUMIÈRE</title>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    *,*::before,*::after{box-sizing:border-box;margin:0;padding:0;}
    :root{
      --ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;
      --stone:#F7F4EF;--warm:#EDE8DF;--muted:#8A8278;
      --border:rgba(168,131,74,0.20);--white:#FFFFFF;
    }
    html,body{min-height:100vh;}
    body{
      font-family:'Inter',sans-serif;
      background:var(--stone);
      color:var(--ink);
      display:flex;
      flex-direction:column;
      min-height:100vh;
    }

    /* NAVBAR */
    .navbar{background:var(--stone);border-bottom:1px solid var(--border);position:sticky;top:0;z-index:999;}
    .nav-inner{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;padding:0 32px;height:68px;}
    .logo{font-family:'Cormorant Garamond',serif;font-size:24px;font-weight:300;letter-spacing:8px;color:var(--ink);text-decoration:none;text-transform:uppercase;}
    .logo em{color:var(--gold);font-style:normal;}

    /* PAGE WRAP */
    .page-wrap{
      flex:1;
      display:flex;
      flex-direction:column;
      align-items:center;
      padding:3rem 2rem;
    }
    .page-inner{
      width:100%;
      max-width:640px;
    }

    /* BACK LINK */
    .back-link{
      display:inline-flex;
      align-items:center;
      gap:8px;
      font-size:11px;
      letter-spacing:1.5px;
      text-transform:uppercase;
      color:var(--muted);
      text-decoration:none;
      margin-bottom:1.5rem;
      transition:color .2s;
    }
    .back-link:hover{color:var(--gold);}

    /* TITLE */
    .page-title{
      font-family:'Cormorant Garamond',serif;
      font-size:2.6rem;
      font-weight:300;
      color:var(--ink);
      margin-bottom:0.3rem;
    }
    .page-title em{font-style:italic;color:var(--gold);}
    .divider{width:40px;height:1px;background:var(--gold);margin:0.7rem 0 2rem;}

    /* ALERTS */
    .alert-success{background:#f0fdf4;border:1px solid #bbf7d0;border-left:3px solid #15803d;color:#15803d;padding:0.8rem 1.2rem;font-size:0.88rem;margin-bottom:1.2rem;display:flex;align-items:center;gap:10px;}
    .alert-error{background:#fef2f2;border:1px solid #fecaca;border-left:3px solid #b33a2e;color:#b33a2e;padding:0.8rem 1.2rem;font-size:0.88rem;margin-bottom:1.2rem;display:flex;align-items:center;gap:10px;}

    /* CARD */
    .card{
      background:var(--white);
      border:1px solid var(--border);
      border-radius:4px;
      padding:3rem 3.5rem;
      box-shadow:0 4px 40px rgba(24,22,15,0.08);
      width:100%;
    }

    /* FORM */
    .form-group{margin-bottom:1.5rem;position:relative;}
    .form-group label{
      display:block;
      font-size:10px;
      letter-spacing:2px;
      text-transform:uppercase;
      color:var(--muted);
      font-weight:500;
      margin-bottom:8px;
    }
    .form-group input{
      width:100%;
      padding:0.9rem 1rem;
      padding-right:3rem;
      border:1px solid var(--border);
      background:var(--stone);
      font-size:0.95rem;
      font-family:'Inter',sans-serif;
      color:var(--ink);
      outline:none;
      transition:border-color 0.2s,background 0.2s;
    }
    .form-group input:focus{border-color:var(--gold);background:var(--white);}
    .toggle-pw{
      position:absolute;
      right:14px;
      bottom:13px;
      cursor:pointer;
      color:var(--muted);
      font-size:15px;
      transition:color .2s;
    }
    .toggle-pw:hover{color:var(--gold);}
    .hint{font-size:11px;color:var(--muted);margin-top:5px;letter-spacing:.3px;}

    /* DIVIDER BETWEEN FIELDS */
    .form-section-label{
      font-size:10px;
      letter-spacing:2.5px;
      text-transform:uppercase;
      color:var(--gold);
      font-weight:500;
      margin:2rem 0 1.2rem;
      padding-bottom:0.6rem;
      border-bottom:1px solid var(--border);
    }

    /* SUBMIT */
    .submit-btn{
      width:100%;
      padding:1rem;
      background:var(--gold);
      color:var(--white);
      border:none;
      font-size:11px;
      font-weight:500;
      letter-spacing:2.5px;
      text-transform:uppercase;
      cursor:pointer;
      font-family:'Inter',sans-serif;
      transition:background 0.2s;
      margin-top:0.8rem;
      display:flex;
      align-items:center;
      justify-content:center;
      gap:10px;
    }
    .submit-btn:hover{background:var(--gold-lt);}

    /* FOOTER */
    footer{
      background:#110e09;
      color:rgba(247,244,239,0.4);
      text-align:center;
      padding:1.2rem;
      font-size:0.82rem;
      margin-top:auto;
    }
    footer em{color:var(--gold);font-style:normal;}

    @media(max-width:600px){
      .card{padding:2rem 1.5rem;}
      .page-title{font-size:2rem;}
    }
  </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="page-wrap">
  <div class="page-inner">

    <a href="index.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Home</a>
    <h1 class="page-title">Change <em>Password</em></h1>
    <div class="divider"></div>

    <% if (pwSuccess != null) { %>
      <div class="alert-success"><i class="fas fa-check-circle"></i> <%= pwSuccess %></div>
    <% } %>
    <% if (pwError != null) { %>
      <div class="alert-error"><i class="fas fa-exclamation-circle"></i> <%= pwError %></div>
    <% } %>

    <div class="card">
      <form action="ChangePasswordServlet" method="post">

        <div class="form-section-label">Current Password</div>
        <div class="form-group">
          <label>Current Password <span style="color:#b33a2e">*</span></label>
          <input type="password" id="oldPw" name="oldPassword"
                 placeholder="Enter your current password" required/>
          <i class="fas fa-eye toggle-pw" onclick="togglePw('oldPw',this)"></i>
        </div>

        <div class="form-section-label">New Password</div>
        <div class="form-group">
          <label>New Password <span style="color:#b33a2e">*</span></label>
          <input type="password" id="newPw" name="newPassword"
                 placeholder="Minimum 6 characters" required minlength="6"/>
          <i class="fas fa-eye toggle-pw" onclick="togglePw('newPw',this)"></i>
          <div class="hint"><i class="fas fa-info-circle" style="margin-right:4px;"></i>Must be at least 6 characters</div>
        </div>
        <div class="form-group">
          <label>Confirm New Password <span style="color:#b33a2e">*</span></label>
          <input type="password" id="confirmPw" name="confirmPassword"
                 placeholder="Re-enter your new password" required/>
          <i class="fas fa-eye toggle-pw" onclick="togglePw('confirmPw',this)"></i>
        </div>

        <button type="submit" class="submit-btn">
          <i class="fas fa-lock"></i> Update Password
        </button>

      </form>
    </div>

  </div>
</div>

<footer><p>&copy; 2026 <em>LUMIÈRE</em> Fine Jewellery. All rights reserved.</p></footer>

<script>
function togglePw(id, icon){
  var input = document.getElementById(id);
  if(input.type === 'password'){
    input.type = 'text';
    icon.classList.replace('fa-eye','fa-eye-slash');
  } else {
    input.type = 'password';
    icon.classList.replace('fa-eye-slash','fa-eye');
  }
}
</script>
</body>
</html>