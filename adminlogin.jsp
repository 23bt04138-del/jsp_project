<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  /* ── Simple credential check ──
     In production: replace with DB lookup + bcrypt.
     Credentials: admin / lumiere@2026                        */
  String error = "";
  if("POST".equals(request.getMethod())){
    String u = request.getParameter("username");
    String p = request.getParameter("password");
    if("admin".equals(u) && "lumiere@2026".equals(p)){
      session.setAttribute("adminUser", u);
      response.sendRedirect("admin.jsp");
      return;
    } else {
      error = "Invalid username or password.";
    }
  }
  /* Redirect if already logged in */
  if(session.getAttribute("adminUser") != null){
    response.sendRedirect("admin.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Login — LUMIÈRE</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{--ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;--stone:#F7F4EF;--warm:#EDE8DF;--muted:#8A8278;--border:rgba(168,131,74,0.18);--white:#fff;--red:#b33a2e}
body{font-family:'Inter',sans-serif;background:var(--ink);min-height:100vh;display:flex;align-items:center;justify-content:center;overflow:hidden}
/* animated background */
.bg-grid{position:fixed;inset:0;background-image:linear-gradient(rgba(168,131,74,.04) 1px,transparent 1px),linear-gradient(90deg,rgba(168,131,74,.04) 1px,transparent 1px);background-size:48px 48px;pointer-events:none}
.bg-orb{position:fixed;width:600px;height:600px;border-radius:50%;background:radial-gradient(circle,rgba(168,131,74,.12),transparent 70%);top:-120px;right:-180px;pointer-events:none;animation:orb 8s ease-in-out infinite alternate}
@keyframes orb{0%{transform:translate(0,0) scale(1)}100%{transform:translate(-40px,60px) scale(1.1)}}

/* card */
.card{position:relative;z-index:1;background:rgba(247,244,239,.04);border:1px solid rgba(168,131,74,.22);backdrop-filter:blur(18px);width:100%;max-width:420px;padding:48px 44px;animation:fadein .5s ease}
@keyframes fadein{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
.logo{font-family:'Cormorant Garamond',serif;font-size:30px;font-weight:300;letter-spacing:9px;text-transform:uppercase;color:var(--stone);text-align:center;margin-bottom:4px}
.logo em{color:var(--gold);font-style:normal}
.logo-sub{font-size:10px;letter-spacing:3px;text-transform:uppercase;color:var(--muted);text-align:center;margin-bottom:36px}
h1{font-family:'Cormorant Garamond',serif;font-size:22px;font-weight:300;color:var(--stone);margin-bottom:6px}
.sub{font-size:12px;color:var(--muted);margin-bottom:28px}
.field{margin-bottom:18px}
.field label{display:block;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:6px}
.input-wrap{position:relative}
.input-wrap i{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:var(--muted);font-size:14px}
.field input{width:100%;background:rgba(247,244,239,.07);border:1px solid rgba(168,131,74,.2);padding:12px 14px 12px 40px;font-size:13px;color:var(--stone);font-family:inherit;outline:none;transition:border-color .2s}
.field input::placeholder{color:rgba(247,244,239,.25)}
.field input:focus{border-color:var(--gold)}
.toggle-pass{position:absolute;right:14px;top:50%;transform:translateY(-50%);color:var(--muted);cursor:pointer;font-size:13px;background:none;border:none}
.toggle-pass:hover{color:var(--gold)}
.error{background:rgba(179,58,46,.15);border:1px solid rgba(179,58,46,.35);border-left:3px solid var(--red);padding:10px 14px;font-size:12px;color:#e07a6e;margin-bottom:18px;display:flex;align-items:center;gap:8px}
.error i{flex-shrink:0}
.btn{width:100%;background:var(--gold);color:var(--ink);border:none;padding:13px;font-size:11px;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;font-weight:500;transition:background .2s;margin-top:4px}
.btn:hover{background:var(--gold-lt)}
.hint{margin-top:24px;font-size:11px;color:rgba(247,244,239,.2);text-align:center;line-height:1.7}
.hint strong{color:rgba(247,244,239,.45);font-weight:400}
.back-link{display:block;text-align:center;margin-top:18px;font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);text-decoration:none}
.back-link:hover{color:var(--gold)}
</style>
</head>
<body>
<div class="bg-grid"></div>
<div class="bg-orb"></div>
<div class="card">
  <div class="logo">LUMIÈRE<em>.</em></div>
  <div class="logo-sub">Admin Console</div>
  <h1>Welcome back</h1>
  <p class="sub">Sign in to manage your store</p>

  <% if(!error.isEmpty()){ %>
  <div class="error"><i class="fas fa-exclamation-circle"></i><%= error %></div>
  <% } %>

  <form method="POST" action="admin-login.jsp" autocomplete="off">
    <div class="field">
      <label>Username</label>
      <div class="input-wrap">
        <i class="fas fa-user"></i>
        <input type="text" name="username" placeholder="admin" required value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
      </div>
    </div>
    <div class="field">
      <label>Password</label>
      <div class="input-wrap">
        <i class="fas fa-lock"></i>
        <input type="password" name="password" id="passInput" placeholder="••••••••••" required>
        <button type="button" class="toggle-pass" onclick="togglePass()"><i class="far fa-eye" id="eyeIcon"></i></button>
      </div>
    </div>
    <button type="submit" class="btn"><i class="fas fa-sign-in-alt"></i> &nbsp;Sign In</button>
  </form>

  <div class="hint">Demo credentials — <strong>admin</strong> / <strong>lumiere@2026</strong></div>
  <a href="index.jsp" class="back-link"><i class="fas fa-arrow-left"></i> &nbsp;Back to Store</a>
</div>
<script>
function togglePass(){
  const i = document.getElementById('passInput');
  const e = document.getElementById('eyeIcon');
  if(i.type==='password'){ i.type='text'; e.className='fas fa-eye-slash'; }
  else { i.type='password'; e.className='far fa-eye'; }
}
</script>
</body>
</html>
