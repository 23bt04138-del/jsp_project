<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.text.SimpleDateFormat" %>
<%
  /* ═══════════════════════════════════════════════
     DB CONFIG — change these to match your setup
  ═══════════════════════════════════════════════ */
  final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
  final String DB_USER = "root";
  final String DB_PASS = "urooz@003";

  /* ── Logout ── */
  if("logout".equals(request.getParameter("action"))){
    session.invalidate();
    response.sendRedirect("admin.jsp");
    return;
  }

  /* ── Handle login POST ── */
  String loginError = "";
  if("POST".equals(request.getMethod()) && "login".equals(request.getParameter("_action"))){
    String u = request.getParameter("username");
    String p = request.getParameter("password");
    if("pulavwala@gmail.com".equals(u) && "123456".equals(p)){
      session.setAttribute("adminUser", u);
      session.setAttribute("adminName", "Super Admin");
      response.sendRedirect("admin.jsp");
      return;
    } else {
      loginError = "Invalid username or password.";
    }
  }

  boolean isLoggedIn = (session.getAttribute("adminUser") != null);
  String adminUser   = isLoggedIn ? (String) session.getAttribute("adminUser") : "—";
  String adminName   = isLoggedIn ? (String) session.getAttribute("adminName")  : "Admin";

  /* ═══════════════════════════════════════════════
     HANDLE ORDER STATUS UPDATE (AJAX POST)
  ═══════════════════════════════════════════════ */
  if("updateOrderStatus".equals(request.getParameter("_action")) && isLoggedIn){
    String orderId   = request.getParameter("orderId");
    String newStatus = request.getParameter("status");
    String[] allowed = {"PENDING","CONFIRMED","SHIPPED","DELIVERED","CANCELLED"};
    boolean valid = false;
    for(String s : allowed) if(s.equals(newStatus)) valid = true;
    if(valid && orderId != null){
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection uc = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        PreparedStatement us = uc.prepareStatement("UPDATE orders SET status=? WHERE order_id=?");
        us.setString(1, newStatus); us.setString(2, orderId);
        us.executeUpdate(); us.close(); uc.close();
        out.print("OK");
      } catch(Exception ex){ out.print("ERROR: " + ex.getMessage()); }
    } else { out.print("INVALID"); }
    return;
  }

  /* ═══════════════════════════════════════════════
     HANDLE USER TOGGLE ACTIVE (AJAX POST)
  ═══════════════════════════════════════════════ */
  if("toggleUser".equals(request.getParameter("_action")) && isLoggedIn){
    String uid      = request.getParameter("userId");
    String isActive = request.getParameter("isActive");
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection uc = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
      PreparedStatement us = uc.prepareStatement("UPDATE users SET is_active=? WHERE id=?");
      us.setInt(1, "1".equals(isActive) ? 1 : 0); us.setString(2, uid);
      us.executeUpdate(); us.close(); uc.close();
      out.print("OK");
    } catch(Exception ex){ out.print("ERROR: " + ex.getMessage()); }
    return;
  }

  /* ═══════════════════════════════════════════════
     FETCH ORDERS FROM DB
  ═══════════════════════════════════════════════ */
  List<Map<String,String>> dbOrders = new ArrayList<>();
  int totalOrders=0, pendingOrders=0, totalOrderRevenue=0;
  String dbError = "";
  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery(
      "SELECT order_id, first_name, last_name, email, phone, city, state, " +
      "payment_method, subtotal, gst, total, status, created_at, items_json " +
      "FROM orders ORDER BY created_at DESC"
    );
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    while(rs.next()){
      Map<String,String> row = new LinkedHashMap<>();
      row.put("order_id",        rs.getString("order_id"));
      row.put("name",            rs.getString("first_name") + " " + rs.getString("last_name"));
      row.put("email",           rs.getString("email"));
      row.put("phone",           rs.getString("phone")    != null ? rs.getString("phone")    : "—");
      row.put("city",            rs.getString("city")     != null ? rs.getString("city")     : "—");
      row.put("state",           rs.getString("state")    != null ? rs.getString("state")    : "—");
      row.put("payment",         rs.getString("payment_method") != null ? rs.getString("payment_method").toUpperCase() : "—");
      row.put("subtotal",        String.format("%.2f", rs.getDouble("subtotal")));
      row.put("gst",             String.format("%.2f", rs.getDouble("gst")));
      row.put("total",           String.format("%.2f", rs.getDouble("total")));
      row.put("status",          rs.getString("status"));
      row.put("created_at",      rs.getTimestamp("created_at") != null ? sdf.format(rs.getTimestamp("created_at")) : "—");
      row.put("items_json",      rs.getString("items_json") != null ? rs.getString("items_json") : "[]");
      dbOrders.add(row);
      totalOrders++;
      if("PENDING".equals(rs.getString("status"))) pendingOrders++;
      totalOrderRevenue += (int)rs.getDouble("total");
    }
    rs.close(); st.close(); conn.close();
  } catch(Exception ex){ dbError = ex.getMessage(); }

  /* ═══════════════════════════════════════════════
     FETCH USERS FROM DB
  ═══════════════════════════════════════════════ */
  List<Map<String,String>> dbUsers = new ArrayList<>();
  int totalUsers=0, activeUsers=0;
  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn2 = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    Statement st2 = conn2.createStatement();
    ResultSet rs2 = st2.executeQuery(
      "SELECT id, first_name, last_name, email, phone, created_at, last_login, is_active " +
      "FROM users ORDER BY created_at DESC"
    );
    SimpleDateFormat sdf2 = new SimpleDateFormat("dd MMM yyyy");
    while(rs2.next()){
      Map<String,String> row = new LinkedHashMap<>();
      row.put("id",          String.valueOf(rs2.getInt("id")));
      row.put("name",        rs2.getString("first_name") + " " + rs2.getString("last_name"));
      row.put("email",       rs2.getString("email"));
      row.put("phone",       rs2.getString("phone")      != null ? rs2.getString("phone")      : "—");
      row.put("created_at",  rs2.getTimestamp("created_at")  != null ? sdf2.format(rs2.getTimestamp("created_at"))  : "—");
      row.put("last_login",  rs2.getTimestamp("last_login")  != null ? sdf2.format(rs2.getTimestamp("last_login"))  : "Never");
      row.put("is_active",   String.valueOf(rs2.getInt("is_active")));
      dbUsers.add(row);
      totalUsers++;
      if(rs2.getInt("is_active") == 1) activeUsers++;
    }
    rs2.close(); st2.close(); conn2.close();
  } catch(Exception ex){ if(dbError.isEmpty()) dbError = ex.getMessage(); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Dashboard — LUMIÈRE</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#18160F; --gold:#A8834A; --gold-lt:#C9A96E;
  --stone:#F7F4EF; --warm:#EDE8DF; --muted:#8A8278;
  --border:rgba(168,131,74,0.18); --white:#fff;
  --red:#b33a2e; --green:#2e7d52; --blue:#1a4f7a;
  --sidebar:200px;
}
html,body{height:100%;overflow:hidden}
body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);font-size:13px;display:flex}

/* ══ SIDEBAR ══ */
.sidebar{width:var(--sidebar);background:var(--ink);display:flex;flex-direction:column;flex-shrink:0;height:100vh;position:sticky;top:0;overflow-y:auto}
.sb-logo{padding:24px 20px 18px;border-bottom:1px solid rgba(168,131,74,.15)}
.sb-logo-text{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;letter-spacing:6px;text-transform:uppercase;color:var(--stone)}
.sb-logo-text em{color:var(--gold);font-style:normal}
.sb-logo-sub{font-size:9px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);margin-top:2px}
.sb-nav{flex:1;padding:16px 0}
.sb-section{font-size:9px;letter-spacing:2px;text-transform:uppercase;color:rgba(247,244,239,.25);padding:12px 20px 6px}
.sb-link{display:flex;align-items:center;gap:10px;padding:9px 20px;font-size:11px;letter-spacing:.5px;color:rgba(247,244,239,.5);cursor:pointer;transition:all .2s;border:none;background:none;width:100%;font-family:inherit;text-align:left;text-decoration:none}
.sb-link i{width:16px;text-align:center;font-size:13px}
.sb-link:hover{color:var(--stone);background:rgba(168,131,74,.08)}
.sb-link.active{color:var(--gold);background:rgba(168,131,74,.12);border-left:2px solid var(--gold)}
.sb-link .badge{margin-left:auto;background:var(--gold);color:var(--ink);font-size:9px;font-weight:600;border-radius:10px;padding:1px 7px}
.sb-footer{padding:16px 20px;border-top:1px solid rgba(168,131,74,.15)}
.sb-user{display:flex;align-items:center;gap:10px;margin-bottom:12px}
.sb-avatar{width:30px;height:30px;background:var(--gold);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:12px;font-weight:600;color:var(--ink);flex-shrink:0}
.sb-username{font-size:11px;color:var(--stone)}
.sb-role{font-size:9px;color:var(--muted)}
.sb-logout{display:flex;align-items:center;gap:8px;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);cursor:pointer;text-decoration:none;transition:color .2s}
.sb-logout:hover{color:var(--red)}

/* ══ MAIN ══ */
.main{flex:1;overflow-y:auto;display:flex;flex-direction:column;height:100vh}
.topbar{background:var(--white);border-bottom:1px solid var(--border);padding:0 28px;height:56px;display:flex;align-items:center;justify-content:space-between;flex-shrink:0;position:sticky;top:0;z-index:100}
.topbar-title{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--ink)}
.topbar-title em{font-style:italic;color:var(--gold)}
.topbar-actions{display:flex;align-items:center;gap:12px}
.btn{display:inline-flex;align-items:center;gap:7px;padding:8px 18px;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;font-weight:500;border:none;transition:all .2s}
.btn-gold{background:var(--gold);color:var(--white)}.btn-gold:hover{background:var(--gold-lt)}
.btn-outline{background:none;border:1px solid var(--border);color:var(--ink)}.btn-outline:hover{border-color:var(--gold);color:var(--gold)}
.btn-danger{background:var(--red);color:var(--white)}.btn-danger:hover{background:#c94030}
.btn-sm{padding:6px 12px;font-size:9px}

/* ══ PAGE PANELS ══ */
.panel{display:none;padding:24px 28px;flex-direction:column;gap:20px}
.panel.active{display:flex}

/* ══ STAT CARDS ══ */
.stats-row{display:grid;grid-template-columns:repeat(4,1fr);gap:16px}
.stat-card{background:var(--white);border:1px solid var(--border);padding:20px 22px;position:relative;overflow:hidden}
.stat-card::after{content:'';position:absolute;bottom:0;left:0;right:0;height:2px;background:var(--gold);transform:scaleX(0);transition:transform .3s}
.stat-card:hover::after{transform:scaleX(1)}
.stat-icon{width:38px;height:38px;background:var(--warm);border:1px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:16px;color:var(--gold);margin-bottom:12px}
.stat-val{font-family:'Cormorant Garamond',serif;font-size:32px;font-weight:300;color:var(--ink);line-height:1}
.stat-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-top:4px}
.stat-delta{font-size:11px;color:var(--green);margin-top:6px}
.stat-delta.down{color:var(--red)}

/* ══ SECTION TITLE ══ */
.sec-head{display:flex;align-items:center;justify-content:space-between;margin-bottom:2px}
.sec-title{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--ink)}
.sec-title em{font-style:italic;color:var(--gold)}
.sec-sub{font-size:11px;color:var(--muted);margin-bottom:16px}

/* ══ TABLE ══ */
.table-wrap{background:var(--white);border:1px solid var(--border);overflow:auto}
table{width:100%;border-collapse:collapse}
thead th{background:var(--ink);color:var(--white);font-size:9px;letter-spacing:1.5px;text-transform:uppercase;font-weight:500;padding:11px 16px;text-align:left;white-space:nowrap}
tbody tr{border-bottom:1px solid var(--border);transition:background .15s}
tbody tr:last-child{border-bottom:none}
tbody tr:hover{background:var(--warm)}
tbody td{padding:10px 16px;font-size:12px;color:var(--ink);vertical-align:middle}
.td-name{font-weight:500}
.td-cat{display:inline-flex;align-items:center;gap:5px;background:var(--warm);border:1px solid var(--border);padding:2px 9px;font-size:9px;letter-spacing:1px;text-transform:uppercase;color:var(--muted)}
.td-badge{display:inline-block;padding:2px 9px;font-size:9px;font-weight:500;letter-spacing:1px;text-transform:uppercase}
.td-badge.active{background:rgba(46,125,82,.1);color:var(--green)}
.td-badge.draft{background:rgba(138,130,120,.1);color:var(--muted)}
.td-badge.low{background:rgba(179,58,46,.1);color:var(--red)}
.td-price{font-weight:500}
.td-actions{display:flex;gap:6px;align-items:center}

/* ══ SEARCH / FILTER BAR ══ */
.bar{display:flex;gap:10px;align-items:center;flex-wrap:wrap;margin-bottom:14px}
.bar-input{flex:1;min-width:180px;background:var(--white);border:1px solid var(--border);padding:8px 12px 8px 36px;font-size:12px;color:var(--ink);font-family:inherit;position:relative}
.bar-input-wrap{position:relative;flex:1;min-width:180px}
.bar-input-wrap i{position:absolute;left:11px;top:50%;transform:translateY(-50%);color:var(--muted);font-size:13px;pointer-events:none}
.bar-input-wrap input{width:100%;background:var(--white);border:1px solid var(--border);padding:8px 12px 8px 34px;font-size:12px;color:var(--ink);font-family:inherit;outline:none}
.bar-input-wrap input:focus{border-color:var(--gold)}
.bar-select{background:var(--white);border:1px solid var(--border);padding:8px 12px;font-size:11px;color:var(--ink);font-family:inherit;cursor:pointer}

/* ══ PRODUCT FORM (modal) ══ */
.overlay{position:fixed;inset:0;background:rgba(24,22,15,.55);z-index:500;display:flex;align-items:center;justify-content:center;padding:20px;opacity:0;pointer-events:none;transition:opacity .25s}
.overlay.open{opacity:1;pointer-events:all}
.modal{background:var(--stone);width:100%;max-width:700px;max-height:92vh;overflow-y:auto;transform:translateY(16px);transition:transform .25s}
.overlay.open .modal{transform:translateY(0)}
.modal-hd{background:var(--ink);padding:18px 24px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:10}
.modal-hd-title{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;color:var(--stone)}
.modal-hd-title em{color:var(--gold);font-style:italic}
.modal-hd-close{background:none;border:none;color:rgba(247,244,239,.5);font-size:18px;cursor:pointer}
.modal-hd-close:hover{color:var(--gold)}
.modal-body{padding:28px 24px;display:flex;flex-direction:column;gap:20px}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:16px}
.form-row.single{grid-template-columns:1fr}
.form-row.three{grid-template-columns:1fr 1fr 1fr}
.field label{display:block;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:6px}
.field input,.field select,.field textarea{width:100%;background:var(--white);border:1px solid var(--border);padding:10px 12px;font-size:13px;color:var(--ink);font-family:inherit;outline:none;transition:border-color .2s;resize:vertical}
.field input:focus,.field select:focus,.field textarea:focus{border-color:var(--gold)}
.field textarea{min-height:80px}
.field .char-count{font-size:10px;color:var(--muted);text-align:right;margin-top:3px}
.field .hint-text{font-size:10px;color:var(--muted);margin-top:4px}
/* image upload area */
.img-drop{border:2px dashed var(--border);padding:30px;text-align:center;cursor:pointer;transition:border-color .2s;background:var(--white)}
.img-drop:hover,.img-drop.drag{border-color:var(--gold);background:var(--warm)}
.img-drop i{font-size:28px;color:var(--muted);margin-bottom:8px}
.img-drop p{font-size:12px;color:var(--muted)}
.img-drop span{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--gold)}
.img-preview-row{display:flex;gap:10px;flex-wrap:wrap;margin-top:10px}
.img-prev{width:70px;height:70px;background:var(--warm);border:1px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:24px;color:var(--gold);opacity:.5;position:relative}
.img-prev-del{position:absolute;top:-6px;right:-6px;width:18px;height:18px;background:var(--red);color:#fff;border-radius:50%;font-size:10px;display:flex;align-items:center;justify-content:center;cursor:pointer;border:none}
/* toggles */
.toggle-row{display:flex;align-items:center;gap:10px;padding:10px 0}
.toggle{position:relative;width:40px;height:22px;flex-shrink:0}
.toggle input{opacity:0;width:0;height:0}
.toggle-slider{position:absolute;inset:0;background:var(--border);cursor:pointer;transition:.3s;border-radius:22px}
.toggle-slider::before{content:'';position:absolute;width:16px;height:16px;left:3px;bottom:3px;background:var(--white);transition:.3s;border-radius:50%}
.toggle input:checked+.toggle-slider{background:var(--gold)}
.toggle input:checked+.toggle-slider::before{transform:translateX(18px)}
.toggle-label{font-size:12px;color:var(--ink)}
/* form actions */
.modal-ft{background:var(--warm);border-top:1px solid var(--border);padding:16px 24px;display:flex;justify-content:flex-end;gap:10px;position:sticky;bottom:0}

/* ══ CONFIRM DIALOG ══ */
.confirm-overlay{position:fixed;inset:0;background:rgba(24,22,15,.65);z-index:600;display:flex;align-items:center;justify-content:center;display:none}
.confirm-overlay.open{display:flex}
.confirm-box{background:var(--stone);padding:32px;max-width:380px;width:100%;text-align:center}
.confirm-icon{font-size:32px;color:var(--red);margin-bottom:14px}
.confirm-title{font-family:'Cormorant Garamond',serif;font-size:22px;font-weight:300;color:var(--ink);margin-bottom:8px}
.confirm-sub{font-size:12px;color:var(--muted);margin-bottom:24px;line-height:1.6}
.confirm-actions{display:flex;gap:10px;justify-content:center}

/* ══ CHART (ASCII-style bars) ══ */
.chart-card{background:var(--white);border:1px solid var(--border);padding:22px}
.chart-title{font-family:'Cormorant Garamond',serif;font-size:17px;font-weight:300;color:var(--ink);margin-bottom:18px}
.chart-title em{color:var(--gold);font-style:italic}
.bar-chart{display:flex;flex-direction:column;gap:10px}
.bar-row{display:flex;align-items:center;gap:12px}
.bar-label{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);width:76px;flex-shrink:0;text-align:right}
.bar-track{flex:1;height:18px;background:var(--warm);border:1px solid var(--border);overflow:hidden;position:relative}
.bar-fill{height:100%;background:linear-gradient(90deg,var(--gold),var(--gold-lt));transition:width 1s ease;position:relative}
.bar-fill::after{content:attr(data-val);position:absolute;right:8px;top:50%;transform:translateY(-50%);font-size:10px;font-weight:600;color:var(--ink);white-space:nowrap}
.bar-val{font-size:11px;font-weight:500;color:var(--ink);width:52px;flex-shrink:0}

/* ══ ACTIVITY FEED ══ */
.activity-list{display:flex;flex-direction:column;gap:0}
.activity-item{display:flex;align-items:flex-start;gap:14px;padding:12px 0;border-bottom:1px solid var(--border)}
.activity-item:last-child{border-bottom:none}
.activity-dot{width:30px;height:30px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:12px;flex-shrink:0;margin-top:2px}
.dot-add{background:rgba(46,125,82,.12);color:var(--green)}
.dot-edit{background:rgba(168,131,74,.12);color:var(--gold)}
.dot-delete{background:rgba(179,58,46,.12);color:var(--red)}
.dot-order{background:rgba(26,79,122,.1);color:var(--blue)}
.activity-text{font-size:12px;color:var(--ink);line-height:1.5}
.activity-text strong{font-weight:500}
.activity-time{font-size:10px;color:var(--muted);margin-top:2px}

/* ══ CATEGORY CARDS (dashboard) ══ */
.cat-cards{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}
.cat-dash-card{background:var(--white);border:1px solid var(--border);padding:18px 16px;cursor:pointer;transition:border-color .2s;position:relative;overflow:hidden}
.cat-dash-card::after{content:'';position:absolute;bottom:0;left:0;right:0;height:2px;background:var(--gold);transform:scaleX(0);transition:transform .3s}
.cat-dash-card:hover{border-color:var(--gold-lt)}
.cat-dash-card:hover::after{transform:scaleX(1)}
.cat-dash-icon{font-size:22px;color:var(--gold);opacity:.6;margin-bottom:10px}
.cat-dash-name{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;color:var(--ink);margin-bottom:3px}
.cat-dash-count{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted)}

/* ══ LOW STOCK ══ */
.low-stock-item{display:flex;align-items:center;gap:14px;padding:10px 0;border-bottom:1px solid var(--border)}
.low-stock-item:last-child{border-bottom:none}
.low-stock-icon{width:34px;height:34px;background:var(--warm);border:1px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:14px;color:var(--gold);flex-shrink:0}
.low-stock-name{flex:1;font-size:12px;font-weight:500;color:var(--ink)}
.low-stock-cat{font-size:10px;color:var(--muted)}
.low-stock-qty{font-size:13px;font-weight:600;color:var(--red)}

/* ══ ORDERS ══ */
.order-status{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;font-size:9px;font-weight:500;letter-spacing:1px;text-transform:uppercase}
.order-status.pending{background:rgba(168,131,74,.1);color:var(--gold)}
.order-status.shipped{background:rgba(26,79,122,.1);color:var(--blue)}
.order-status.delivered{background:rgba(46,125,82,.1);color:var(--green)}
.order-status.cancelled{background:rgba(179,58,46,.1);color:var(--red)}
.order-status::before{content:'';width:5px;height:5px;border-radius:50%;background:currentColor}

/* ══ TOAST ══ */
.toast{position:fixed;bottom:22px;right:22px;background:var(--ink);color:var(--stone);padding:11px 18px;border-left:3px solid var(--gold);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s;pointer-events:none}
.toast.on{transform:translateY(0);opacity:1}
.toast i{color:var(--gold)}

/* ══ EMPTY STATE ══ */
.empty{text-align:center;padding:56px 0;color:var(--muted)}
.empty i{font-size:34px;color:var(--border);display:block;margin-bottom:14px}
.empty p{font-size:13px}

/* ══ PAGINATION ══ */
.pagination{display:flex;align-items:center;gap:4px;margin-top:14px;justify-content:flex-end}
.pg-btn{background:var(--white);border:1px solid var(--border);padding:5px 12px;font-size:11px;color:var(--muted);cursor:pointer;font-family:inherit;transition:all .2s}
.pg-btn:hover,.pg-btn.active{background:var(--gold);color:var(--white);border-color:var(--gold)}

/* ══ RESPONSIVE ══ */
@media(max-width:900px){
  :root{--sidebar:56px}
  .sb-logo-text,.sb-logo-sub,.sb-section,.sb-link span,.sb-username,.sb-role,.sb-logout span{display:none}
  .sb-link{justify-content:center;padding:12px}
  .sb-link i{width:auto;font-size:16px}
  .stats-row{grid-template-columns:repeat(2,1fr)}
  .cat-cards{grid-template-columns:repeat(2,1fr)}
  .form-row{grid-template-columns:1fr}
}
@media(max-width:600px){
  .stats-row{grid-template-columns:1fr 1fr}
  .main{overflow-x:hidden}
  .panel{padding:16px}
  .topbar{padding:0 14px}
}

/* ══ ORDER STATUS BADGES ══ */
.os-PENDING   {background:rgba(168,131,74,.12);color:var(--gold)}
.os-CONFIRMED {background:rgba(26,79,122,.12);color:var(--blue)}
.os-SHIPPED   {background:rgba(46,100,160,.12);color:#2563eb}
.os-DELIVERED {background:rgba(46,125,82,.12);color:var(--green)}
.os-CANCELLED {background:rgba(179,58,46,.12);color:var(--red)}
.os-badge{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;font-size:9px;font-weight:600;letter-spacing:1px;text-transform:uppercase;border-radius:2px}
.os-badge::before{content:'';width:5px;height:5px;border-radius:50%;background:currentColor}
.pay-badge{display:inline-block;padding:2px 8px;font-size:9px;font-weight:600;letter-spacing:1px;text-transform:uppercase;background:var(--warm);border:1px solid var(--border);color:var(--muted)}

/* ══ ORDER DETAIL MODAL ══ */
.order-modal-overlay{position:fixed;inset:0;background:rgba(24,22,15,.6);z-index:700;display:none;align-items:center;justify-content:center;padding:20px}
.order-modal-overlay.open{display:flex}
.order-modal{background:var(--stone);width:100%;max-width:680px;max-height:90vh;overflow-y:auto}
.order-modal-hd{background:var(--ink);padding:16px 22px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:10}
.order-modal-hd h2{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;color:var(--stone)}
.order-modal-hd h2 em{color:var(--gold);font-style:italic}
.order-modal-body{padding:24px 22px;display:flex;flex-direction:column;gap:18px}
.order-info-grid{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.order-info-item label{font-size:9px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);display:block;margin-bottom:3px}
.order-info-item span{font-size:12px;color:var(--ink);font-weight:500}
.order-items-table{width:100%;border-collapse:collapse;font-size:12px}
.order-items-table th{background:var(--ink);color:var(--white);font-size:9px;letter-spacing:1.5px;text-transform:uppercase;padding:9px 12px;text-align:left}
.order-items-table td{padding:9px 12px;border-bottom:1px solid var(--border);color:var(--ink)}
.order-items-table tr:last-child td{border-bottom:none}
.order-totals{background:var(--white);border:1px solid var(--border);padding:14px 16px}
.order-total-row{display:flex;justify-content:space-between;font-size:12px;color:var(--muted);margin-bottom:6px}
.order-total-row.grand{font-size:15px;font-weight:600;color:var(--ink);border-top:1px solid var(--border);padding-top:10px;margin-top:4px}
.status-update-bar{display:flex;gap:10px;align-items:center;background:var(--white);border:1px solid var(--border);padding:14px 16px}
.status-update-bar label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);flex-shrink:0}

/* ══ USER TABLE SPECIFICS ══ */
.user-active{background:rgba(46,125,82,.1);color:var(--green)}
.user-inactive{background:rgba(179,58,46,.1);color:var(--red)}
.user-avatar-cell{width:34px;height:34px;border-radius:50%;background:var(--gold);display:inline-flex;align-items:center;justify-content:center;font-size:12px;font-weight:600;color:var(--ink)}

/* ══ DB ERROR BANNER ══ */
.db-error{background:rgba(179,58,46,.1);border:1px solid rgba(179,58,46,.3);border-left:3px solid var(--red);padding:10px 16px;font-size:12px;color:var(--red);margin-bottom:10px;display:flex;align-items:center;gap:8px}

/* ══ LOGIN OVERLAY ══ */
.login-overlay{position:fixed;inset:0;z-index:2000;background:var(--ink);display:flex;align-items:center;justify-content:center;overflow:hidden}
.login-overlay.hidden{display:none}
.login-bg-grid{position:absolute;inset:0;background-image:linear-gradient(rgba(168,131,74,.04) 1px,transparent 1px),linear-gradient(90deg,rgba(168,131,74,.04) 1px,transparent 1px);background-size:48px 48px;pointer-events:none}
.login-bg-orb{position:absolute;width:600px;height:600px;border-radius:50%;background:radial-gradient(circle,rgba(168,131,74,.13),transparent 70%);top:-120px;right:-180px;pointer-events:none;animation:orb 8s ease-in-out infinite alternate}
@keyframes orb{0%{transform:translate(0,0) scale(1)}100%{transform:translate(-40px,60px) scale(1.1)}}
.login-card{position:relative;z-index:1;background:rgba(247,244,239,.04);border:1px solid rgba(168,131,74,.22);backdrop-filter:blur(18px);width:100%;max-width:420px;padding:48px 44px;animation:fadein .5s ease}
@keyframes fadein{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
.login-logo{font-family:'Cormorant Garamond',serif;font-size:30px;font-weight:300;letter-spacing:9px;text-transform:uppercase;color:var(--stone);text-align:center;margin-bottom:4px}
.login-logo em{color:var(--gold);font-style:normal}
.login-logo-sub{font-size:10px;letter-spacing:3px;text-transform:uppercase;color:var(--muted);text-align:center;margin-bottom:36px}
.login-h1{font-family:'Cormorant Garamond',serif;font-size:22px;font-weight:300;color:var(--stone);margin-bottom:6px}
.login-sub{font-size:12px;color:var(--muted);margin-bottom:28px}
.login-field{margin-bottom:18px}
.login-field label{display:block;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:6px}
.login-input-wrap{position:relative}
.login-input-wrap i{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:var(--muted);font-size:14px;pointer-events:none}
.login-input-wrap input{width:100%;background:rgba(247,244,239,.07);border:1px solid rgba(168,131,74,.2);padding:12px 14px 12px 40px;font-size:13px;color:var(--stone);font-family:inherit;outline:none;transition:border-color .2s}
.login-input-wrap input::placeholder{color:rgba(247,244,239,.25)}
.login-input-wrap input:focus{border-color:var(--gold)}
.login-toggle-pass{position:absolute;right:14px;top:50%;transform:translateY(-50%);color:var(--muted);cursor:pointer;font-size:13px;background:none;border:none}
.login-toggle-pass:hover{color:var(--gold)}
.login-error{background:rgba(179,58,46,.15);border:1px solid rgba(179,58,46,.35);border-left:3px solid var(--red);padding:10px 14px;font-size:12px;color:#e07a6e;margin-bottom:18px;display:flex;align-items:center;gap:8px;line-height:1.5}
.login-error i{flex-shrink:0}
.login-btn{width:100%;background:var(--gold);color:var(--ink);border:none;padding:13px;font-size:11px;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;font-weight:500;transition:background .2s;margin-top:4px;display:flex;align-items:center;justify-content:center;gap:8px}
.login-btn:hover{background:var(--gold-lt)}
.login-hint{margin-top:24px;font-size:11px;color:rgba(247,244,239,.2);text-align:center;line-height:1.7}
.login-hint strong{color:rgba(247,244,239,.45);font-weight:400}
.login-store-link{display:block;text-align:center;margin-top:16px;font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);text-decoration:none;transition:color .2s}
.login-store-link:hover{color:var(--gold)}
/* blurred dashboard preview behind login */
.dashboard-blur{filter:blur(6px);pointer-events:none;user-select:none;position:fixed;inset:0;z-index:1999;overflow:hidden}
</style>
</head>
<body>

<% if(!isLoggedIn){ %>
<!-- ══ BLURRED DASHBOARD PREVIEW ══ -->
<div class="dashboard-blur">
  <div style="display:flex;height:100vh;background:var(--stone)">
    <div style="width:200px;background:var(--ink);flex-shrink:0"></div>
    <div style="flex:1;padding:24px;display:flex;flex-direction:column;gap:20px">
      <div style="height:56px;background:var(--white);border-bottom:1px solid var(--border)"></div>
      <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:16px">
        <div style="background:var(--white);border:1px solid var(--border);height:96px;padding:20px"></div>
        <div style="background:var(--white);border:1px solid var(--border);height:96px;padding:20px"></div>
        <div style="background:var(--white);border:1px solid var(--border);height:96px;padding:20px"></div>
        <div style="background:var(--white);border:1px solid var(--border);height:96px;padding:20px"></div>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px">
        <div style="background:var(--white);border:1px solid var(--border);height:220px"></div>
        <div style="background:var(--white);border:1px solid var(--border);height:220px"></div>
      </div>
    </div>
  </div>
</div>

<!-- ══ LOGIN OVERLAY ══ -->
<div class="login-overlay" id="loginOverlay">
  <div class="login-bg-grid"></div>
  <div class="login-bg-orb"></div>
  <div class="login-card">
    <div class="login-logo">LUMIÈRE<em>.</em></div>
    <div class="login-logo-sub">Admin Console</div>
    <div class="login-h1">Welcome back</div>
    <p class="login-sub">Sign in to manage your store</p>

    <% if(!loginError.isEmpty()){ %>
    <div class="login-error"><i class="fas fa-exclamation-circle"></i><span><%= loginError %></span></div>
    <% } %>

    <form method="POST" action="admin.jsp" autocomplete="off">
      <input type="hidden" name="_action" value="login">
      <div class="login-field">
        <label>Username</label>
        <div class="login-input-wrap">
          <i class="fas fa-user"></i>
          <input type="text" name="username" placeholder="admin" required autofocus
            value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
        </div>
      </div>
      <div class="login-field">
        <label>Password</label>
        <div class="login-input-wrap">
          <i class="fas fa-lock"></i>
          <input type="password" name="password" id="loginPassInput" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required>
          <button type="button" class="login-toggle-pass" onclick="toggleLoginPass()">
            <i class="far fa-eye" id="loginEyeIcon"></i>
          </button>
        </div>
      </div>
      <button type="submit" class="login-btn">
        <i class="fas fa-sign-in-alt"></i> Sign In to Dashboard
      </button>
    </form>

    <div class="login-hint">Default credentials &mdash; <strong>admin</strong> / <strong>lumiere@2026</strong></div>
    <a href="index.jsp" class="login-store-link"><i class="fas fa-arrow-left"></i> &nbsp;Back to Store</a>
  </div>
</div>
<% } %>

<!-- ══════════ SIDEBAR ══════════ -->
<aside class="sidebar">
  <div class="sb-logo">
    <div class="sb-logo-text">LUM<em>.</em></div>
    <div class="sb-logo-sub">Admin Panel</div>
  </div>
  <nav class="sb-nav">
    <div class="sb-section">Main</div>
    <button class="sb-link active" onclick="showPanel('dashboard',this)">
      <i class="fas fa-th-large"></i><span>Dashboard</span>
    </button>
    <button class="sb-link" onclick="showPanel('products',this)">
      <i class="fas fa-gem"></i><span>Products</span>
      <span class="badge" id="sbProductCount">12</span>
    </button>
    <button class="sb-link" onclick="showPanel('categories',this)">
      <i class="fas fa-tags"></i><span>Categories</span>
    </button>
    <button class="sb-link" onclick="showPanel('orders',this)">
      <i class="fas fa-shopping-bag"></i><span>Orders</span>
      <span class="badge"><%= pendingOrders %></span>
    </button>
    <button class="sb-link" onclick="showPanel('users',this)">
      <i class="fas fa-users"></i><span>Users</span>
      <span class="badge"><%= totalUsers %></span>
    </button>
    <div class="sb-section">Store</div>
    <button class="sb-link" onclick="showPanel('coupons',this)">
      <i class="fas fa-ticket-alt"></i><span>Coupons</span>
    </button>
    <button class="sb-link" onclick="showPanel('inventory',this)">
      <i class="fas fa-boxes"></i><span>Inventory</span>
    </button>
    <button class="sb-link" onclick="showPanel('analytics',this)">
      <i class="fas fa-chart-bar"></i><span>Analytics</span>
    </button>
    <div class="sb-section">Config</div>
    <button class="sb-link" onclick="showPanel('settings',this)">
      <i class="fas fa-cog"></i><span>Settings</span>
    </button>
  </nav>
  <div class="sb-footer">
    <div class="sb-user">
      <div class="sb-avatar">A</div>
      <div><div class="sb-username"><%= adminUser %></div><div class="sb-role">Super Admin</div></div>
    </div>
    <a class="sb-logout" href="admin.jsp?action=logout">
      <i class="fas fa-sign-out-alt"></i><span>Logout</span>
    </a>
  </div>
</aside>

<!-- ══════════ MAIN ══════════ -->
<div class="main">
  <!-- TOPBAR -->
  <div class="topbar">
    <div class="topbar-title" id="topbarTitle">Dashboard <em>Overview</em></div>
    <div class="topbar-actions">
      <button class="btn btn-outline btn-sm" onclick="showPanel('products',document.querySelector('[onclick*=\"products\"]'))">
        <i class="fas fa-plus"></i> Quick Add
      </button>
      <a href="index.jsp" class="btn btn-outline btn-sm" target="_blank">
        <i class="fas fa-external-link-alt"></i> View Store
      </a>
    </div>
  </div>

  <!-- ══ PANEL: DASHBOARD ══ -->
  <div class="panel active" id="panelDashboard">
    <!-- Stats -->
    <div class="stats-row">
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-gem"></i></div>
        <div class="stat-val" id="statProducts">12</div>
        <div class="stat-label">Total Products</div>
        <div class="stat-delta"><i class="fas fa-arrow-up"></i> +3 this month</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-shopping-bag"></i></div>
        <div class="stat-val"><%= totalOrders %></div>
        <div class="stat-label">Total Orders</div>
        <div class="stat-delta"><i class="fas fa-clock"></i> <%= pendingOrders %> pending</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-rupee-sign"></i></div>
        <div class="stat-val">₹<%= totalOrderRevenue >= 100000 ? String.format("%.1fL", totalOrderRevenue/100000.0) : String.format("%.0fK", totalOrderRevenue/1000.0) %></div>
        <div class="stat-label">Total Revenue</div>
        <div class="stat-delta"><i class="fas fa-arrow-up"></i> From <%= totalOrders %> orders</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-users"></i></div>
        <div class="stat-val"><%= totalUsers %></div>
        <div class="stat-label">Registered Users</div>
        <div class="stat-delta"><i class="fas fa-circle" style="color:var(--green)"></i> <%= activeUsers %> active</div>
      </div>
    </div>

    <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px">
      <!-- Sales by category -->
      <div class="chart-card">
        <div class="chart-title">Sales by <em>Category</em></div>
        <div class="bar-chart">
          <div class="bar-row"><span class="bar-label">Earrings</span><div class="bar-track"><div class="bar-fill" style="width:82%" data-val="₹1.4L"></div></div><span class="bar-val">₹1.4L</span></div>
          <div class="bar-row"><span class="bar-label">Necklaces</span><div class="bar-track"><div class="bar-fill" style="width:68%" data-val="₹1.1L"></div></div><span class="bar-val">₹1.1L</span></div>
          <div class="bar-row"><span class="bar-label">Rings</span><div class="bar-track"><div class="bar-fill" style="width:55%" data-val="₹92K"></div></div><span class="bar-val">₹92K</span></div>
          <div class="bar-row"><span class="bar-label">Bracelets</span><div class="bar-track"><div class="bar-fill" style="width:38%" data-val="₹62K"></div></div><span class="bar-val">₹62K</span></div>
        </div>
      </div>
      <!-- Activity feed -->
      <div class="chart-card">
        <div class="chart-title">Recent <em>Activity</em></div>
        <div class="activity-list" id="activityFeed">
          <div class="activity-item">
            <div class="activity-dot dot-order"><i class="fas fa-shopping-bag"></i></div>
            <div><div class="activity-text">New order <strong>#LUM-1042</strong> · Solitaire Diamond Studs</div><div class="activity-time">2 min ago</div></div>
          </div>
          <div class="activity-item">
            <div class="activity-dot dot-add"><i class="fas fa-plus"></i></div>
            <div><div class="activity-text">Product added — <strong>Éclat Chandelier Earrings</strong></div><div class="activity-time">18 min ago</div></div>
          </div>
          <div class="activity-item">
            <div class="activity-dot dot-edit"><i class="fas fa-pen"></i></div>
            <div><div class="activity-text">Price updated — <strong>Diamond Tennis Bracelet</strong></div><div class="activity-time">1 hr ago</div></div>
          </div>
          <div class="activity-item">
            <div class="activity-dot dot-delete"><i class="fas fa-trash"></i></div>
            <div><div class="activity-text">Product removed — <strong>Old Silver Ring</strong></div><div class="activity-time">3 hrs ago</div></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Category quick nav -->
    <div>
      <div class="sec-head"><div class="sec-title">Categories <em>At a Glance</em></div></div>
      <div class="sec-sub">Click a category to manage its products</div>
      <div class="cat-cards">
        <div class="cat-dash-card" onclick="filterProductsByCategory('rings');showPanel('products',null)">
          <div class="cat-dash-icon"><i class="fas fa-ring"></i></div>
          <div class="cat-dash-name">Rings</div>
          <div class="cat-dash-count" id="dashRingCount">3 products</div>
        </div>
        <div class="cat-dash-card" onclick="filterProductsByCategory('necklaces');showPanel('products',null)">
          <div class="cat-dash-icon"><i class="fas fa-gem"></i></div>
          <div class="cat-dash-name">Necklaces</div>
          <div class="cat-dash-count" id="dashNeckCount">3 products</div>
        </div>
        <div class="cat-dash-card" onclick="filterProductsByCategory('earrings');showPanel('products',null)">
          <div class="cat-dash-icon"><i class="fas fa-star"></i></div>
          <div class="cat-dash-name">Earrings</div>
          <div class="cat-dash-count" id="dashEarCount">3 products</div>
        </div>
        <div class="cat-dash-card" onclick="filterProductsByCategory('bracelets');showPanel('products',null)">
          <div class="cat-dash-icon"><i class="fas fa-circle-notch"></i></div>
          <div class="cat-dash-name">Bracelets</div>
          <div class="cat-dash-count" id="dashBracCount">3 products</div>
        </div>
      </div>
    </div>

    <!-- Low stock -->
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px">
      <div class="chart-card">
        <div class="chart-title">Low <em>Stock Alert</em></div>
        <div id="lowStockList">
          <div class="low-stock-item">
            <div class="low-stock-icon"><i class="fas fa-ring"></i></div>
            <div><div class="low-stock-name">Éclat Solitaire Diamond Ring</div><div class="low-stock-cat">Rings</div></div>
            <div class="low-stock-qty">2 left</div>
          </div>
          <div class="low-stock-item">
            <div class="low-stock-icon"><i class="fas fa-star"></i></div>
            <div><div class="low-stock-name">Solitaire Diamond Studs</div><div class="low-stock-cat">Earrings</div></div>
            <div class="low-stock-qty">1 left</div>
          </div>
          <div class="low-stock-item">
            <div class="low-stock-icon"><i class="fas fa-circle-notch"></i></div>
            <div><div class="low-stock-name">Diamond Tennis Bracelet</div><div class="low-stock-cat">Bracelets</div></div>
            <div class="low-stock-qty">3 left</div>
          </div>
        </div>
      </div>
      <div class="chart-card">
        <div class="chart-title">Top <em>Selling Products</em></div>
        <div class="bar-chart">
          <div class="bar-row"><span class="bar-label" style="width:100px;font-size:9px">Diamond Studs</span><div class="bar-track"><div class="bar-fill" style="width:90%" data-val="42 sold"></div></div></div>
          <div class="bar-row"><span class="bar-label" style="width:100px;font-size:9px">Solitaire Ring</span><div class="bar-track"><div class="bar-fill" style="width:72%" data-val="34 sold"></div></div></div>
          <div class="bar-row"><span class="bar-label" style="width:100px;font-size:9px">Gold Bangle</span><div class="bar-track"><div class="bar-fill" style="width:58%" data-val="27 sold"></div></div></div>
          <div class="bar-row"><span class="bar-label" style="width:100px;font-size:9px">Pearl Pendant</span><div class="bar-track"><div class="bar-fill" style="width:40%" data-val="19 sold"></div></div></div>
        </div>
      </div>
    </div>
  </div><!-- /dashboard -->

  <!-- ══ PANEL: PRODUCTS ══ -->
  <div class="panel" id="panelProducts">
    <div class="sec-head">
      <div>
        <div class="sec-title">Manage <em>Products</em></div>
        <div class="sec-sub">Add, edit, or remove products by category</div>
      </div>
      <button class="btn btn-gold" onclick="openProductModal()">
        <i class="fas fa-plus"></i> Add Product
      </button>
    </div>
    <!-- Filter bar -->
    <div class="bar">
      <div class="bar-input-wrap">
        <i class="fas fa-search"></i>
        <input type="text" id="prodSearch" placeholder="Search products…" oninput="renderProducts()">
      </div>
      <select class="bar-select" id="prodCatFilter" onchange="renderProducts()">
        <option value="all">All Categories</option>
        <option value="rings">Rings</option>
        <option value="necklaces">Necklaces</option>
        <option value="earrings">Earrings</option>
        <option value="bracelets">Bracelets</option>
      </select>
      <select class="bar-select" id="prodStatusFilter" onchange="renderProducts()">
        <option value="all">All Status</option>
        <option value="active">Active</option>
        <option value="draft">Draft</option>
      </select>
    </div>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>Product Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Original</th>
            <th>Metal / Style</th>
            <th>Stock</th>
            <th>Status</th>
            <th>Badge</th>
            <th style="text-align:right">Actions</th>
          </tr>
        </thead>
        <tbody id="productsTableBody"></tbody>
      </table>
    </div>
    <div class="empty" id="prodEmpty" style="display:none"><i class="fas fa-search"></i><p>No products match your filters.</p></div>
    <div class="pagination" id="prodPagination"></div>
  </div><!-- /products -->

  <!-- ══ PANEL: CATEGORIES ══ -->
  <div class="panel" id="panelCategories">
    <div class="sec-head">
      <div>
        <div class="sec-title">Manage <em>Categories</em></div>
        <div class="sec-sub">Control category visibility and details</div>
      </div>
      <button class="btn btn-gold" onclick="openCatModal()"><i class="fas fa-plus"></i> Add Category</button>
    </div>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Icon</th><th>Category Name</th><th>Slug</th><th>Products</th><th>Visible</th><th style="text-align:right">Actions</th></tr></thead>
        <tbody id="catTableBody"></tbody>
      </table>
    </div>
  </div>

  <!-- ══ PANEL: ORDERS (REAL DB) ══ -->
  <div class="panel" id="panelOrders">
    <div class="sec-head">
      <div>
        <div class="sec-title">Manage <em>Orders</em></div>
        <div class="sec-sub">
          <%= totalOrders %> total orders &nbsp;·&nbsp;
          <%= pendingOrders %> pending &nbsp;·&nbsp;
          Total revenue: ₹<%= String.format("%,.2f", (double)totalOrderRevenue) %>
        </div>
      </div>
    </div>

    <% if(!dbError.isEmpty()){ %>
    <div class="db-error"><i class="fas fa-exclamation-circle"></i> DB Error: <%= dbError %></div>
    <% } %>

    <div class="bar">
      <div class="bar-input-wrap">
        <i class="fas fa-search"></i>
        <input type="text" id="orderSearch" placeholder="Search order ID, name, email…" oninput="filterOrders()">
      </div>
      <select class="bar-select" id="orderStatusFilter" onchange="filterOrders()">
        <option value="ALL">All Status</option>
        <option value="PENDING">Pending</option>
        <option value="CONFIRMED">Confirmed</option>
        <option value="SHIPPED">Shipped</option>
        <option value="DELIVERED">Delivered</option>
        <option value="CANCELLED">Cancelled</option>
      </select>
      <select class="bar-select" id="orderPayFilter" onchange="filterOrders()">
        <option value="ALL">All Payment</option>
        <option value="CARD">Card</option>
        <option value="UPI">UPI</option>
        <option value="NET">Net Banking</option>
        <option value="COD">COD</option>
      </select>
    </div>

    <div class="table-wrap">
      <table id="ordersTable">
        <thead>
          <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>City</th>
            <th>Payment</th>
            <th>Total (₹)</th>
            <th>Date</th>
            <th>Status</th>
            <th style="text-align:right">Action</th>
          </tr>
        </thead>
        <tbody id="ordersRealBody">
          <% for(Map<String,String> o : dbOrders){ %>
          <tr class="order-row"
              data-status="<%= o.get("status") %>"
              data-pay="<%= o.get("payment") %>"
              data-search="<%= (o.get("order_id")+o.get("name")+o.get("email")).toLowerCase() %>">
            <td><strong style="font-family:monospace;font-size:11px"><%= o.get("order_id") %></strong></td>
            <td>
              <div style="font-weight:500"><%= o.get("name") %></div>
              <div style="font-size:10px;color:var(--muted)"><%= o.get("email") %></div>
            </td>
            <td style="font-size:11px;color:var(--muted)"><%= o.get("city") %>, <%= o.get("state") %></td>
            <td><span class="pay-badge"><%= o.get("payment") %></span></td>
            <td class="td-price">₹<%= String.format("%,.2f", Double.parseDouble(o.get("total"))) %></td>
            <td style="font-size:11px;color:var(--muted);white-space:nowrap"><%= o.get("created_at") %></td>
            <td>
              <span class="os-badge os-<%= o.get("status") %>"><%= o.get("status") %></span>
            </td>
            <td>
              <div class="td-actions" style="justify-content:flex-end;gap:6px">
                <button class="btn btn-outline btn-sm"
                  onclick="openOrderDetail(
                    '<%= o.get("order_id").replace("'","\\'") %>',
                    '<%= o.get("name").replace("'","\\'") %>',
                    '<%= o.get("email").replace("'","\\'") %>',
                    '<%= o.get("phone").replace("'","\\'") %>',
                    '<%= o.get("city").replace("'","\\'") %>',
                    '<%= o.get("state").replace("'","\\'") %>',
                    '<%= o.get("payment") %>',
                    '<%= o.get("subtotal") %>',
                    '<%= o.get("gst") %>',
                    '<%= o.get("total") %>',
                    '<%= o.get("status") %>',
                    '<%= o.get("created_at").replace("'","\\'") %>',
                    `<%= o.get("items_json").replace("`","\\`").replace("\\","\\\\") %>`
                  )">
                  <i class="fas fa-eye"></i>
                </button>
              </div>
            </td>
          </tr>
          <% } %>
          <% if(dbOrders.isEmpty()){ %>
          <tr><td colspan="8" style="text-align:center;padding:48px;color:var(--muted)">
            <i class="fas fa-shopping-bag" style="font-size:28px;display:block;margin-bottom:12px;color:var(--border)"></i>
            No orders found in the database.
          </td></tr>
          <% } %>
        </tbody>
      </table>
    </div>
    <div style="font-size:11px;color:var(--muted);margin-top:8px;text-align:right" id="orderCount">
      Showing <span id="orderShownCount"><%= dbOrders.size() %></span> of <%= dbOrders.size() %> orders
    </div>
  </div>

  <!-- ══ PANEL: USERS (REAL DB) ══ -->
  <div class="panel" id="panelUsers">
    <div class="sec-head">
      <div>
        <div class="sec-title">Manage <em>Users</em></div>
        <div class="sec-sub">
          <%= totalUsers %> registered &nbsp;·&nbsp;
          <%= activeUsers %> active &nbsp;·&nbsp;
          <%= totalUsers - activeUsers %> disabled
        </div>
      </div>
    </div>

    <% if(!dbError.isEmpty()){ %>
    <div class="db-error"><i class="fas fa-exclamation-circle"></i> DB Error: <%= dbError %></div>
    <% } %>

    <!-- Stats row -->
    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:14px">
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-users"></i></div>
        <div class="stat-val"><%= totalUsers %></div>
        <div class="stat-label">Total Users</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-user-check"></i></div>
        <div class="stat-val"><%= activeUsers %></div>
        <div class="stat-label">Active Users</div>
        <div class="stat-delta"><i class="fas fa-circle" style="color:var(--green)"></i> Can login</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon"><i class="fas fa-user-slash"></i></div>
        <div class="stat-val"><%= totalUsers - activeUsers %></div>
        <div class="stat-label">Disabled Users</div>
        <div class="stat-delta down"><i class="fas fa-ban"></i> Blocked from login</div>
      </div>
    </div>

    <div class="bar">
      <div class="bar-input-wrap">
        <i class="fas fa-search"></i>
        <input type="text" id="userSearch" placeholder="Search name, email, phone…" oninput="filterUsers()">
      </div>
      <select class="bar-select" id="userStatusFilter" onchange="filterUsers()">
        <option value="ALL">All Users</option>
        <option value="1">Active Only</option>
        <option value="0">Disabled Only</option>
      </select>
    </div>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>User</th>
            <th>Phone</th>
            <th>Joined</th>
            <th>Last Login</th>
            <th>Status</th>
            <th style="text-align:right">Actions</th>
          </tr>
        </thead>
        <tbody id="usersRealBody">
          <% int uNum=0; for(Map<String,String> u : dbUsers){ uNum++; %>
          <tr class="user-row"
              data-active="<%= u.get("is_active") %>"
              data-search="<%= (u.get("name")+u.get("email")+u.get("phone")).toLowerCase() %>">
            <td style="color:var(--muted)"><%= uNum %></td>
            <td>
              <div style="display:flex;align-items:center;gap:10px">
                <div class="user-avatar-cell">
                  <%= u.get("name").length() > 0 ? String.valueOf(u.get("name").charAt(0)).toUpperCase() : "U" %>
                </div>
                <div>
                  <div style="font-weight:500"><%= u.get("name") %></div>
                  <div style="font-size:10px;color:var(--muted)"><%= u.get("email") %></div>
                </div>
              </div>
            </td>
            <td style="font-size:12px"><%= u.get("phone") %></td>
            <td style="font-size:11px;color:var(--muted)"><%= u.get("created_at") %></td>
            <td style="font-size:11px;color:var(--muted)"><%= u.get("last_login") %></td>
            <td>
              <% if("1".equals(u.get("is_active"))){ %>
                <span class="td-badge user-active">Active</span>
              <% } else { %>
                <span class="td-badge user-inactive">Disabled</span>
              <% } %>
            </td>
            <td>
              <div class="td-actions" style="justify-content:flex-end;gap:6px">
                <% if("1".equals(u.get("is_active"))){ %>
                <button class="btn btn-danger btn-sm"
                  onclick="toggleUserStatus('<%= u.get("id") %>','0',this)"
                  title="Disable user">
                  <i class="fas fa-ban"></i> Disable
                </button>
                <% } else { %>
                <button class="btn btn-gold btn-sm"
                  onclick="toggleUserStatus('<%= u.get("id") %>','1',this)"
                  title="Enable user">
                  <i class="fas fa-check"></i> Enable
                </button>
                <% } %>
              </div>
            </td>
          </tr>
          <% } %>
          <% if(dbUsers.isEmpty()){ %>
          <tr><td colspan="7" style="text-align:center;padding:48px;color:var(--muted)">
            <i class="fas fa-users" style="font-size:28px;display:block;margin-bottom:12px;color:var(--border)"></i>
            No users found in the database.
          </td></tr>
          <% } %>
        </tbody>
      </table>
    </div>
    <div style="font-size:11px;color:var(--muted);margin-top:8px;text-align:right">
      Showing <span id="userShownCount"><%= dbUsers.size() %></span> of <%= dbUsers.size() %> users
    </div>
  </div>

  <!-- ══ PANEL: COUPONS ══ -->
  <div class="panel" id="panelCoupons">
    <div class="sec-head">
      <div><div class="sec-title">Discount <em>Coupons</em></div><div class="sec-sub">Create and manage coupon codes</div></div>
      <button class="btn btn-gold" onclick="openCouponModal()"><i class="fas fa-plus"></i> New Coupon</button>
    </div>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Code</th><th>Type</th><th>Value</th><th>Min Order</th><th>Used</th><th>Expires</th><th>Status</th><th style="text-align:right">Actions</th></tr></thead>
        <tbody id="couponsTableBody"></tbody>
      </table>
    </div>
  </div>

  <!-- ══ PANEL: INVENTORY ══ -->
  <div class="panel" id="panelInventory">
    <div class="sec-head">
      <div><div class="sec-title">Stock <em>Inventory</em></div><div class="sec-sub">Monitor and update product stock levels</div></div>
    </div>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Product</th><th>Category</th><th>Current Stock</th><th>Min Threshold</th><th>Status</th><th style="text-align:right">Update</th></tr></thead>
        <tbody id="inventoryTableBody"></tbody>
      </table>
    </div>
  </div>

  <!-- ══ PANEL: ANALYTICS ══ -->
  <div class="panel" id="panelAnalytics">
    <div class="sec-head"><div class="sec-title">Store <em>Analytics</em></div></div>
    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:16px">
      <div class="stat-card"><div class="stat-icon"><i class="fas fa-eye"></i></div><div class="stat-val">12,430</div><div class="stat-label">Page Views (Month)</div><div class="stat-delta"><i class="fas fa-arrow-up"></i> +18%</div></div>
      <div class="stat-card"><div class="stat-icon"><i class="fas fa-mouse-pointer"></i></div><div class="stat-val">3.4%</div><div class="stat-label">Conversion Rate</div><div class="stat-delta"><i class="fas fa-arrow-up"></i> +0.5%</div></div>
      <div class="stat-card"><div class="stat-icon"><i class="fas fa-undo"></i></div><div class="stat-val">2.1%</div><div class="stat-label">Return Rate</div><div class="stat-delta down"><i class="fas fa-arrow-down"></i> Good</div></div>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px">
      <div class="chart-card">
        <div class="chart-title">Monthly <em>Revenue Trend</em></div>
        <div class="bar-chart">
          <div class="bar-row"><span class="bar-label">Jan</span><div class="bar-track"><div class="bar-fill" style="width:45%" data-val="₹2.8L"></div></div></div>
          <div class="bar-row"><span class="bar-label">Feb</span><div class="bar-track"><div class="bar-fill" style="width:52%" data-val="₹3.1L"></div></div></div>
          <div class="bar-row"><span class="bar-label">Mar</span><div class="bar-track"><div class="bar-fill" style="width:60%" data-val="₹3.6L"></div></div></div>
          <div class="bar-row"><span class="bar-label">Apr</span><div class="bar-track"><div class="bar-fill" style="width:72%" data-val="₹4.0L"></div></div></div>
          <div class="bar-row"><span class="bar-label">May</span><div class="bar-track"><div class="bar-fill" style="width:78%" data-val="₹4.1L"></div></div></div>
          <div class="bar-row"><span class="bar-label">Jun</span><div class="bar-track"><div class="bar-fill" style="width:82%" data-val="₹4.2L"></div></div></div>
        </div>
      </div>
      <div class="chart-card">
        <div class="chart-title">Traffic by <em>Source</em></div>
        <div class="bar-chart">
          <div class="bar-row"><span class="bar-label">Direct</span><div class="bar-track"><div class="bar-fill" style="width:70%" data-val="5,200"></div></div></div>
          <div class="bar-row"><span class="bar-label">Organic</span><div class="bar-track"><div class="bar-fill" style="width:55%" data-val="3,800"></div></div></div>
          <div class="bar-row"><span class="bar-label">Social</span><div class="bar-track"><div class="bar-fill" style="width:42%" data-val="2,900"></div></div></div>
          <div class="bar-row"><span class="bar-label">Referral</span><div class="bar-track"><div class="bar-fill" style="width:20%" data-val="530"></div></div></div>
        </div>
      </div>
    </div>
  </div>

  <!-- ══ PANEL: SETTINGS ══ -->
  <div class="panel" id="panelSettings">
    <div class="sec-head"><div class="sec-title">Store <em>Settings</em></div></div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;max-width:800px">
      <div class="chart-card">
        <div class="chart-title">General <em>Settings</em></div>
        <div style="display:flex;flex-direction:column;gap:14px">
          <div class="field"><label>Store Name</label><input type="text" value="LUMIÈRE Fine Jewellery"></div>
          <div class="field"><label>Contact Email</label><input type="email" value="admin@lumiere.in"></div>
          <div class="field"><label>Currency</label><select><option>INR (₹)</option><option>USD ($)</option></select></div>
          <div class="toggle-row"><label class="toggle"><input type="checkbox" checked><span class="toggle-slider"></span></label><span class="toggle-label">Maintenance Mode</span></div>
          <button class="btn btn-gold btn-sm" onclick="toast('Settings saved ✓')"><i class="fas fa-save"></i> Save Changes</button>
        </div>
      </div>
      <div class="chart-card">
        <div class="chart-title">Admin <em>Account</em></div>
        <div style="display:flex;flex-direction:column;gap:14px">
          <div class="field"><label>Username</label><input type="text" value="<%= adminUser %>"></div>
          <div class="field"><label>New Password</label><input type="password" placeholder="Leave blank to keep current"></div>
          <div class="field"><label>Confirm Password</label><input type="password" placeholder="Confirm new password"></div>
          <button class="btn btn-gold btn-sm" onclick="toast('Account updated ✓')"><i class="fas fa-user-edit"></i> Update Account</button>
        </div>
      </div>
    </div>
  </div>

</div><!-- /main -->

<!-- ══════════ PRODUCT FORM MODAL ══════════ -->
<div class="overlay" id="productOverlay" onclick="closeProductModal(event)">
  <div class="modal" id="productModal">
    <div class="modal-hd">
      <div class="modal-hd-title" id="productModalTitle">Add <em>New Product</em></div>
      <button class="modal-hd-close" onclick="closeProductModalBtn()">✕</button>
    </div>
    <div class="modal-body">
      <input type="hidden" id="editProductId" value="">
      <div class="form-row">
        <div class="field">
          <label>Product Name *</label>
          <input type="text" id="fName" placeholder="e.g. Éclat Solitaire Diamond Ring" maxlength="80" oninput="updateCharCount('fName','fNameCount',80)">
          <div class="char-count"><span id="fNameCount">0</span>/80</div>
        </div>
        <div class="field">
          <label>Brand / Metal</label>
          <input type="text" id="fBrand" placeholder="e.g. 18K Gold">
        </div>
      </div>
      <div class="form-row three">
        <div class="field">
          <label>Category *</label>
          <select id="fCategory" onchange="updateAttrOptions()">
            <option value="">-- Select --</option>
            <option value="rings">Rings</option>
            <option value="necklaces">Necklaces</option>
            <option value="earrings">Earrings</option>
            <option value="bracelets">Bracelets</option>
          </select>
        </div>
        <div class="field">
          <label id="fAttrLabel">Metal / Style *</label>
          <select id="fAttr">
            <option value="">-- Select Category First --</option>
          </select>
        </div>
        <div class="field">
          <label>Badge</label>
          <select id="fBadge">
            <option value="">None</option>
            <option value="Bestseller">Bestseller</option>
            <option value="New">New</option>
            <option value="Sale">Sale</option>
            <option value="Limited">Limited</option>
          </select>
        </div>
      </div>
      <div class="form-row three">
        <div class="field">
          <label>Selling Price (₹) *</label>
          <input type="number" id="fPrice" placeholder="42500" min="0">
        </div>
        <div class="field">
          <label>Original Price (₹)</label>
          <input type="number" id="fOriginal" placeholder="55000" min="0">
          <div class="hint-text">Leave blank if no discount</div>
        </div>
        <div class="field">
          <label>Stock Quantity</label>
          <input type="number" id="fStock" placeholder="10" min="0" value="10">
        </div>
      </div>
      <div class="form-row single">
        <div class="field">
          <label>Description</label>
          <textarea id="fDesc" placeholder="Short product description…" maxlength="200" oninput="updateCharCount('fDesc','fDescCount',200)"></textarea>
          <div class="char-count"><span id="fDescCount">0</span>/200</div>
        </div>
      </div>
      <div class="form-row">
        <div>
          <label style="font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);display:block;margin-bottom:6px">Product Image</label>
          <div class="img-drop" id="imgDrop" onclick="document.getElementById('imgFile').click()" ondragover="this.classList.add('drag')" ondragleave="this.classList.remove('drag')">
            <i class="fas fa-cloud-upload-alt"></i>
            <p>Click to upload or drag &amp; drop</p>
            <span>PNG, JPG up to 5 MB</span>
          </div>
          <input type="file" id="imgFile" accept="image/*" style="display:none" onchange="previewImg(this)">
          <div class="img-preview-row" id="imgPreviewRow"></div>
          <!-- ═══ IMAGE URL FIELD (NEW) ═══ -->
          <div class="field" style="margin-top:10px">
            <label>Image URL (optional)</label>
            <input type="text" id="fImageUrl" placeholder="https://... paste a direct image link">
            <div class="hint-text">Paste a direct image URL if not uploading a file. This takes priority over the upload.</div>
          </div>
        </div>
        <div style="display:flex;flex-direction:column;gap:12px;justify-content:center">
          <div class="toggle-row">
            <label class="toggle"><input type="checkbox" id="fActive" checked><span class="toggle-slider"></span></label>
            <span class="toggle-label">Product Active (visible in store)</span>
          </div>
          <div class="toggle-row">
            <label class="toggle"><input type="checkbox" id="fFeatured"><span class="toggle-slider"></span></label>
            <span class="toggle-label">Featured on Homepage</span>
          </div>
          <div class="toggle-row">
            <label class="toggle"><input type="checkbox" id="fNewIn"><span class="toggle-slider"></span></label>
            <span class="toggle-label">Show in New In</span>
          </div>
        </div>
      </div>
    </div>
    <div class="modal-ft">
      <button class="btn btn-outline" onclick="closeProductModalBtn()">Cancel</button>
      <button class="btn btn-gold" onclick="saveProduct()"><i class="fas fa-save"></i> Save Product</button>
    </div>
  </div>
</div>

<!-- ══════════ CATEGORY MODAL ══════════ -->
<div class="overlay" id="catOverlay" onclick="closeCatModal(event)">
  <div class="modal" style="max-width:440px">
    <div class="modal-hd">
      <div class="modal-hd-title" id="catModalTitle">Add <em>Category</em></div>
      <button class="modal-hd-close" onclick="closeCatModalBtn()">✕</button>
    </div>
    <div class="modal-body">
      <input type="hidden" id="editCatId">
      <div class="field"><label>Category Name *</label><input type="text" id="cName" placeholder="e.g. Rings"></div>
      <div class="field"><label>Slug *</label><input type="text" id="cSlug" placeholder="e.g. rings"><div class="hint-text">Used in URL: product.jsp?cat=rings</div></div>
      <div class="field"><label>Icon (FA class)</label><input type="text" id="cIcon" placeholder="fas fa-ring"></div>
      <div class="field"><label>Description</label><textarea id="cDesc" placeholder="Brief category description…"></textarea></div>
      <div class="toggle-row"><label class="toggle"><input type="checkbox" id="cVisible" checked><span class="toggle-slider"></span></label><span class="toggle-label">Visible in store</span></div>
    </div>
    <div class="modal-ft">
      <button class="btn btn-outline" onclick="closeCatModalBtn()">Cancel</button>
      <button class="btn btn-gold" onclick="saveCat()"><i class="fas fa-save"></i> Save Category</button>
    </div>
  </div>
</div>

<!-- ══════════ COUPON MODAL ══════════ -->
<div class="overlay" id="couponOverlay" onclick="closeCouponModal(event)">
  <div class="modal" style="max-width:440px">
    <div class="modal-hd">
      <div class="modal-hd-title">Create <em>Coupon</em></div>
      <button class="modal-hd-close" onclick="closeCouponModalBtn()">✕</button>
    </div>
    <div class="modal-body">
      <div class="field"><label>Coupon Code *</label><input type="text" id="cpCode" placeholder="e.g. LUMIERE20" style="text-transform:uppercase"></div>
      <div class="form-row">
        <div class="field"><label>Discount Type</label><select id="cpType"><option value="percent">Percentage (%)</option><option value="flat">Flat (₹)</option></select></div>
        <div class="field"><label>Value *</label><input type="number" id="cpVal" placeholder="e.g. 20" min="0"></div>
      </div>
      <div class="form-row">
        <div class="field"><label>Min Order (₹)</label><input type="number" id="cpMin" placeholder="0" min="0"></div>
        <div class="field"><label>Expiry Date</label><input type="date" id="cpExpiry"></div>
      </div>
      <div class="toggle-row"><label class="toggle"><input type="checkbox" id="cpActive" checked><span class="toggle-slider"></span></label><span class="toggle-label">Active</span></div>
    </div>
    <div class="modal-ft">
      <button class="btn btn-outline" onclick="closeCouponModalBtn()">Cancel</button>
      <button class="btn btn-gold" onclick="saveCoupon()"><i class="fas fa-save"></i> Create Coupon</button>
    </div>
  </div>
</div>

<!-- ══════════ ORDER DETAIL MODAL ══════════ -->
<div class="order-modal-overlay" id="orderDetailOverlay" onclick="if(event.target===this)closeOrderDetail()">
  <div class="order-modal">
    <div class="order-modal-hd">
      <h2>Order <em id="omOrderId"></em></h2>
      <button style="background:none;border:none;color:rgba(247,244,239,.5);font-size:18px;cursor:pointer" onclick="closeOrderDetail()">✕</button>
    </div>
    <div class="order-modal-body">

      <!-- Customer + order info -->
      <div class="order-info-grid">
        <div class="order-info-item"><label>Customer</label><span id="omName"></span></div>
        <div class="order-info-item"><label>Email</label><span id="omEmail"></span></div>
        <div class="order-info-item"><label>Phone</label><span id="omPhone"></span></div>
        <div class="order-info-item"><label>Location</label><span id="omLocation"></span></div>
        <div class="order-info-item"><label>Payment Method</label><span id="omPayment"></span></div>
        <div class="order-info-item"><label>Order Date</label><span id="omDate"></span></div>
      </div>

      <!-- Items -->
      <div>
        <div style="font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:8px">Items Ordered</div>
        <div class="table-wrap" style="border:1px solid var(--border)">
          <table class="order-items-table" id="omItemsTable">
            <thead><tr><th>Product</th><th>Qty</th><th>Price</th><th>Subtotal</th></tr></thead>
            <tbody id="omItemsBody"></tbody>
          </table>
        </div>
      </div>

      <!-- Totals -->
      <div class="order-totals">
        <div class="order-total-row"><span>Subtotal</span><span>₹<span id="omSubtotal"></span></span></div>
        <div class="order-total-row"><span>GST (18%)</span><span>₹<span id="omGst"></span></span></div>
        <div class="order-total-row grand"><span>Total</span><span>₹<span id="omTotal"></span></span></div>
      </div>

      <!-- Status update -->
      <div class="status-update-bar">
        <label>Update Status</label>
        <select class="bar-select" id="omStatusSelect">
          <option value="PENDING">Pending</option>
          <option value="CONFIRMED">Confirmed</option>
          <option value="SHIPPED">Shipped</option>
          <option value="DELIVERED">Delivered</option>
          <option value="CANCELLED">Cancelled</option>
        </select>
        <button class="btn btn-gold btn-sm" onclick="submitOrderStatus()">
          <i class="fas fa-save"></i> Update
        </button>
        <span id="omStatusMsg" style="font-size:11px;color:var(--green);display:none">✓ Updated</span>
      </div>

    </div>
  </div>
</div>

<!-- ══════════ DELETE CONFIRM ══════════ -->
<div class="confirm-overlay" id="confirmOverlay">
  <div class="confirm-box">
    <div class="confirm-icon"><i class="fas fa-exclamation-triangle"></i></div>
    <div class="confirm-title">Delete Product?</div>
    <div class="confirm-sub" id="confirmSub">This will permanently remove the product. This action cannot be undone.</div>
    <div class="confirm-actions">
      <button class="btn btn-outline" onclick="closeConfirm()">Cancel</button>
      <button class="btn btn-danger" onclick="confirmDelete()"><i class="fas fa-trash"></i> Delete</button>
    </div>
  </div>
</div>

<!-- ══════════ TOAST ══════════ -->
<div class="toast" id="adminToast"><i class="fas fa-check-circle"></i><span id="adminToastMsg"></span></div>

<script>
/* ══════════════════════════════════════════════════
   DATA STORE  (localStorage — replace with API/DB)
══════════════════════════════════════════════════ */
const STORE_KEY = 'lumiere_admin_products';
const CAT_KEY   = 'lumiere_admin_cats';
const CPN_KEY   = 'lumiere_admin_coupons';

const DEFAULT_PRODUCTS = [
  {id:1,name:'Éclat Solitaire Diamond Ring',brand:'18K Gold',category:'rings',attr:'gold',badge:'Bestseller',price:42500,original:55000,stock:2,status:'active',featured:true,newIn:true,desc:'Timeless solitaire set in 18K gold.'},
  {id:2,name:'Stacking Ring Set',brand:'14K Gold',category:'rings',attr:'gold',badge:'New',price:9800,original:12500,stock:15,status:'active',featured:false,newIn:true,desc:'Three stackable rings in gold.'},
  {id:3,name:'Pearl Halo Ring',brand:'Sterling Silver',category:'rings',attr:'silver',badge:'',price:6200,original:0,stock:8,status:'active',featured:false,newIn:false,desc:'Lustrous pearl halo design.'},
  {id:4,name:'Lumière Diamond Pendant',brand:'18K Gold',category:'necklaces',attr:'pendant',badge:'Bestseller',price:52000,original:65000,stock:5,status:'active',featured:true,newIn:false,desc:'Brilliant-cut diamond pendant.'},
  {id:5,name:'Paperclip Chain Necklace',brand:'Sterling Silver',category:'necklaces',attr:'chain',badge:'New',price:8500,original:11000,stock:20,status:'active',featured:false,newIn:true,desc:'Modern paperclip link chain.'},
  {id:6,name:'Three-Layer Celestial Necklace',brand:'14K Gold',category:'necklaces',attr:'layered',badge:'',price:39000,original:48000,stock:6,status:'draft',featured:false,newIn:false,desc:'Three delicate gold layers.'},
  {id:7,name:'Solitaire Diamond Studs',brand:'18K Gold',category:'earrings',attr:'stud',badge:'Bestseller',price:38000,original:48000,stock:1,status:'active',featured:true,newIn:false,desc:'Classic 0.5ct diamond studs.'},
  {id:8,name:'Classic Huggie Hoops',brand:'Sterling Silver',category:'earrings',attr:'hoop',badge:'New',price:6400,original:8200,stock:18,status:'active',featured:false,newIn:true,desc:'Sleek huggie-style hoops.'},
  {id:9,name:'Pearl & Diamond Drop Earrings',brand:'18K Rose Gold',category:'earrings',attr:'drop',badge:'',price:29500,original:0,stock:7,status:'active',featured:false,newIn:false,desc:'South sea pearl with diamond accents.'},
  {id:10,name:'Diamond Tennis Bracelet',brand:'18K Gold',category:'bracelets',attr:'tennis',badge:'New',price:46000,original:58000,stock:3,status:'active',featured:true,newIn:true,desc:'Classic 3ct diamond tennis bracelet.'},
  {id:11,name:'Classic Gold Bangle',brand:'22K Gold',category:'bracelets',attr:'bangle',badge:'Bestseller',price:7200,original:9500,stock:12,status:'active',featured:false,newIn:false,desc:'Traditional 22K gold bangle.'},
  {id:12,name:'Éclat Diamond Cuff',brand:'Platinum',category:'bracelets',attr:'cuff',badge:'Bestseller',price:82000,original:0,stock:4,status:'active',featured:false,newIn:false,desc:'Bold sculptural platinum cuff.'},
];

const DEFAULT_CATS = [
  {id:1,name:'Rings',    slug:'rings',    icon:'fas fa-ring',       desc:'Gold, silver, platinum rings',   visible:true},
  {id:2,name:'Necklaces',slug:'necklaces',icon:'fas fa-gem',        desc:'Pendants, chains, chokers',       visible:true},
  {id:3,name:'Earrings', slug:'earrings', icon:'fas fa-star',       desc:'Studs, hoops, drops, chandeliers',visible:true},
  {id:4,name:'Bracelets',slug:'bracelets',icon:'fas fa-circle-notch',desc:'Tennis, bangles, cuffs, charms', visible:true},
];

const DEFAULT_COUPONS = [
  {id:1,code:'LUMIERE20',type:'percent',value:20,min:5000, used:14,expiry:'2026-12-31',active:true},
  {id:2,code:'NEWUSER10',type:'flat',   value:1000,min:3000,used:32,expiry:'2026-08-31',active:true},
  {id:3,code:'FESTIVE15',type:'percent',value:15,min:8000, used:8, expiry:'2026-07-15',active:false},
];

const DEFAULT_ORDERS = [
  {id:'LUM-1042',customer:'Priya Sharma',product:'Solitaire Diamond Studs',amount:'₹38,000',date:'22 Jun 2026',status:'pending'},
  {id:'LUM-1041',customer:'Anjali Mehta', product:'Classic Gold Bangle',   amount:'₹7,200', date:'22 Jun 2026',status:'shipped'},
  {id:'LUM-1040',customer:'Riya Patel',   product:'Diamond Pendant',       amount:'₹52,000',date:'21 Jun 2026',status:'delivered'},
  {id:'LUM-1039',customer:'Neha Gupta',   product:'Pearl Halo Ring',       amount:'₹6,200', date:'21 Jun 2026',status:'cancelled'},
  {id:'LUM-1038',customer:'Kavya Joshi',  product:'Huggie Hoops',          amount:'₹6,400', date:'20 Jun 2026',status:'delivered'},
];

function getProducts(){ try{return JSON.parse(localStorage.getItem(STORE_KEY))||DEFAULT_PRODUCTS;}catch(e){return DEFAULT_PRODUCTS;} }
function getCats(){     try{return JSON.parse(localStorage.getItem(CAT_KEY))||DEFAULT_CATS;}catch(e){return DEFAULT_CATS;} }
function getCoupons(){  try{return JSON.parse(localStorage.getItem(CPN_KEY))||DEFAULT_COUPONS;}catch(e){return DEFAULT_COUPONS;} }
function saveProducts(p){ localStorage.setItem(STORE_KEY, JSON.stringify(p)); refreshDashboardCounts(); }
function saveCats(c){     localStorage.setItem(CAT_KEY, JSON.stringify(c)); }
function saveCoupons(c){  localStorage.setItem(CPN_KEY, JSON.stringify(c)); }

/* ══ SIDEBAR NAV ══ */
const panelTitles = {
  dashboard:'Dashboard <em>Overview</em>',
  products:'Manage <em>Products</em>',
  categories:'Manage <em>Categories</em>',
  orders:'Manage <em>Orders</em>',
  users:'Manage <em>Users</em>',
  coupons:'Discount <em>Coupons</em>',
  inventory:'Stock <em>Inventory</em>',
  analytics:'Store <em>Analytics</em>',
  settings:'Store <em>Settings</em>',
};
function showPanel(name, btn){
  document.querySelectorAll('.panel').forEach(p=>p.classList.remove('active'));
  document.getElementById('panel'+name.charAt(0).toUpperCase()+name.slice(1)).classList.add('active');
  document.querySelectorAll('.sb-link').forEach(b=>b.classList.remove('active'));
  if(btn) btn.classList.add('active');
  else { document.querySelectorAll('.sb-link').forEach(b=>{ if(b.getAttribute('onclick')&&b.getAttribute('onclick').includes("'"+name+"'")) b.classList.add('active'); }); }
  document.getElementById('topbarTitle').innerHTML = panelTitles[name]||name;
  if(name==='products')   renderProducts();
  if(name==='categories') renderCats();
  if(name==='orders')     renderOrders();
  if(name==='coupons')    renderCoupons();
  if(name==='inventory')  renderInventory();
}

/* ══ PRODUCTS TABLE ══ */
const ATTR_MAP = {
  rings:    [{v:'gold',l:'Gold'},{v:'silver',l:'Silver'},{v:'platinum',l:'Platinum'},{v:'rose-gold',l:'Rose Gold'}],
  necklaces:[{v:'pendant',l:'Pendant'},{v:'chain',l:'Chain'},{v:'choker',l:'Choker'},{v:'layered',l:'Layered'}],
  earrings: [{v:'stud',l:'Studs'},{v:'hoop',l:'Hoops'},{v:'drop',l:'Drop'},{v:'chandelier',l:'Chandelier'}],
  bracelets:[{v:'tennis',l:'Tennis'},{v:'bangle',l:'Bangle'},{v:'cuff',l:'Cuff'},{v:'charm',l:'Charm'}],
};
const CAT_ICONS = {rings:'fas fa-ring',necklaces:'fas fa-gem',earrings:'fas fa-star',bracelets:'fas fa-circle-notch'};

let prodPage = 1;
const PROD_PER_PAGE = 8;

function filterProductsByCategory(cat){
  document.getElementById('prodCatFilter').value = cat;
}

function renderProducts(){
  const search   = (document.getElementById('prodSearch').value||'').toLowerCase();
  const catF     = document.getElementById('prodCatFilter').value;
  const statusF  = document.getElementById('prodStatusFilter').value;
  let products   = getProducts();

  let filtered = products.filter(p=>{
    const matchSearch = p.name.toLowerCase().includes(search)||p.brand.toLowerCase().includes(search);
    const matchCat    = catF==='all'||p.category===catF;
    const matchStatus = statusF==='all'||p.status===statusF;
    return matchSearch&&matchCat&&matchStatus;
  });

  const total = filtered.length;
  const pages = Math.ceil(total/PROD_PER_PAGE)||1;
  if(prodPage>pages) prodPage=1;
  const slice = filtered.slice((prodPage-1)*PROD_PER_PAGE, prodPage*PROD_PER_PAGE);

  const tbody = document.getElementById('productsTableBody');
  if(slice.length===0){ tbody.innerHTML=''; document.getElementById('prodEmpty').style.display='block'; }
  else { document.getElementById('prodEmpty').style.display='none'; }

  tbody.innerHTML = slice.map((p,i)=>{
    const off = p.original>0 ? Math.round((1-p.price/p.original)*100) : 0;
    const stockStatus = p.stock<=3 ? 'low' : p.status==='draft' ? 'draft' : 'active';
    var badgeHtml = p.badge ? '<span class="td-badge active">'+p.badge+'</span>' : '-';
    var origHtml  = p.original>0 ? '&#8377;'+p.original.toLocaleString('en-IN') : '-';
    var catIcon   = CAT_ICONS[p.category]||'fas fa-gem';
    var rowNum    = (prodPage-1)*PROD_PER_PAGE+i+1;
    return '<tr>'
      +'<td style="color:var(--muted)">'+rowNum+'</td>'
      +'<td><div class="td-name">'+p.name+'</div><div style="font-size:10px;color:var(--muted);margin-top:2px">'+(p.desc||'')+'</div></td>'
      +'<td><span class="td-cat"><i class="'+catIcon+'"></i> '+p.category+'</span></td>'
      +'<td class="td-price">&#8377;'+p.price.toLocaleString('en-IN')+'</td>'
      +'<td style="color:var(--muted);text-decoration:line-through;font-size:11px">'+origHtml+'</td>'
      +'<td><span style="font-size:11px">'+(p.attr||'-')+'</span></td>'
      +'<td><span class="td-badge '+stockStatus+'">'+p.stock+' '+(p.stock<=3?'&#9888;':'units')+'</span></td>'
      +'<td><span class="td-badge '+p.status+'">'+p.status+'</span></td>'
      +'<td>'+badgeHtml+'</td>'
      +'<td><div class="td-actions" style="justify-content:flex-end">'
        +'<button class="btn btn-outline btn-sm" onclick="editProduct('+p.id+')"><i class="fas fa-pen"></i></button>'
        +'<button class="btn btn-danger btn-sm" onclick="askDelete('+p.id+',\''+p.name.replace(/'/g,"\\'")+'\')" ><i class="fas fa-trash"></i></button>'
      +'</div></td>'
      +'</tr>';
  }).join('');

  /* Pagination */
  let pag = '';
  for(let pg=1;pg<=pages;pg++) pag+='<button class="pg-btn'+(pg===prodPage?' active':'')+'" onclick="prodPage='+pg+';renderProducts()">'+pg+'</button>';
  document.getElementById('prodPagination').innerHTML = pages>1?pag:'';

  /* update badge count */
  document.getElementById('sbProductCount').textContent = products.length;
  document.getElementById('statProducts').textContent   = products.length;
}

/* ══ PRODUCT MODAL ══ */
function openProductModal(id=null){
  document.getElementById('editProductId').value = id||'';
  const isEdit = id!=null;
  document.getElementById('productModalTitle').innerHTML = isEdit ? 'Edit <em>Product</em>' : 'Add <em>New Product</em>';
  if(isEdit){
    const p = getProducts().find(x=>x.id===id);
    if(!p) return;
    document.getElementById('fName').value     = p.name;
    document.getElementById('fBrand').value    = p.brand;
    document.getElementById('fCategory').value = p.category;
    updateAttrOptions();
    document.getElementById('fAttr').value     = p.attr;
    document.getElementById('fBadge').value    = p.badge;
    document.getElementById('fPrice').value    = p.price;
    document.getElementById('fOriginal').value = p.original||'';
    document.getElementById('fStock').value    = p.stock;
    document.getElementById('fDesc').value     = p.desc||'';
    document.getElementById('fActive').checked   = p.status==='active';
    document.getElementById('fFeatured').checked = p.featured||false;
    document.getElementById('fNewIn').checked    = p.newIn||false;
    /* ═══ POPULATE IMAGE URL when editing ═══ */
    document.getElementById('fImageUrl').value   = p.image||'';
    updateCharCount('fName','fNameCount',80);
    updateCharCount('fDesc','fDescCount',200);
  } else {
    document.getElementById('fName').value=''; document.getElementById('fBrand').value='';
    document.getElementById('fCategory').value=''; document.getElementById('fAttr').value='';
    document.getElementById('fBadge').value=''; document.getElementById('fPrice').value='';
    document.getElementById('fOriginal').value=''; document.getElementById('fStock').value='10';
    document.getElementById('fDesc').value='';
    document.getElementById('fActive').checked=true; document.getElementById('fFeatured').checked=false;
    document.getElementById('fNewIn').checked=false;
    document.getElementById('fImageUrl').value='';
    document.getElementById('fNameCount').textContent='0';
    document.getElementById('fDescCount').textContent='0';
    updateAttrOptions();
  }
  document.getElementById('imgPreviewRow').innerHTML='';
  document.getElementById('productOverlay').classList.add('open');
  document.body.style.overflow='hidden';
}
function editProduct(id){ openProductModal(id); }
function closeProductModal(e){ if(e.target===document.getElementById('productOverlay')) closeProductModalBtn(); }
function closeProductModalBtn(){ document.getElementById('productOverlay').classList.remove('open'); document.body.style.overflow=''; }

function updateAttrOptions(){
  const cat = document.getElementById('fCategory').value;
  const attrs = ATTR_MAP[cat]||[];
  const labels = {rings:'Metal',necklaces:'Style',earrings:'Type',bracelets:'Type'};
  document.getElementById('fAttrLabel').textContent = labels[cat]||'Style';
  document.getElementById('fAttr').innerHTML = attrs.length
    ? attrs.map(function(a){ return '<option value="'+a.v+'">'+a.l+'</option>'; }).join('')
    : '<option value="">-- Select Category First --</option>';
}

function saveProduct() {
  const name  = document.getElementById('fName').value.trim();
  const cat   = document.getElementById('fCategory').value;
  const price = parseFloat(document.getElementById('fPrice').value);
  if (!name)  { toast('Product name is required'); return; }
  if (!cat)   { toast('Please select a category'); return; }
  if (!price) { toast('Price is required'); return; }

  // Copy modal values into the hidden form
  document.getElementById('hEditId').value   = document.getElementById('editProductId').value;
  document.getElementById('hName').value     = name;
  document.getElementById('hBrand').value    = document.getElementById('fBrand').value.trim();
  document.getElementById('hCategory').value = cat;
  document.getElementById('hAttr').value     = document.getElementById('fAttr').value;
  document.getElementById('hBadge').value    = document.getElementById('fBadge').value;
  document.getElementById('hPrice').value    = price;
  document.getElementById('hOriginal').value = document.getElementById('fOriginal').value;
  document.getElementById('hStock').value    = document.getElementById('fStock').value || '10';
  document.getElementById('hDesc').value     = document.getElementById('fDesc').value.trim();

  // Checkboxes — send '1' when checked, omit (empty) when not
  // The servlet checks != null, so we set a value only when checked
  document.getElementById('hActive').value   = document.getElementById('fActive').checked   ? '1' : '';
  document.getElementById('hFeatured').value = document.getElementById('fFeatured').checked ? '1' : '';
  document.getElementById('hNewIn').value    = document.getElementById('fNewIn').checked    ? '1' : '';

  // Copy the selected file from the visible picker to the hidden form's file input
  const visibleFile = document.getElementById('imgFile');
  const hiddenFile  = document.getElementById('hImgFile');
  if (visibleFile.files && visibleFile.files.length > 0) {
    // DataTransfer trick: copy the FileList across inputs
    const dt = new DataTransfer();
    dt.items.add(visibleFile.files[0]);
    hiddenFile.files = dt.files;
  }

  document.getElementById('productForm').submit();
}

/* ══ DELETE ══ */
let deleteTargetId = null;
function askDelete(id, name){
  deleteTargetId = id;
  document.getElementById('confirmSub').textContent = 'You are about to delete "'+name+'". This cannot be undone.';
  document.getElementById('confirmOverlay').classList.add('open');
}
function closeConfirm(){ document.getElementById('confirmOverlay').classList.remove('open'); deleteTargetId=null; }
function confirmDelete(){
  if(!deleteTargetId) return;
  const products = getProducts().filter(p=>p.id!==deleteTargetId);
  saveProducts(products);
  closeConfirm();
  renderProducts();
  toast('Product deleted');
}

/* ══ CATEGORIES TABLE ══ */
function renderCats(){
  const cats = getCats();
  const products = getProducts();
  document.getElementById('catTableBody').innerHTML = cats.map(c=>{
    const count = products.filter(p=>p.category===c.slug).length;
    var visClass = c.visible?'active':'draft';
    var visLabel = c.visible?'Visible':'Hidden';
    var eyeIcon  = c.visible?'-slash':'';
    return '<tr>'
      +'<td><i class="'+c.icon+'" style="color:var(--gold);font-size:16px"></i></td>'
      +'<td class="td-name">'+c.name+'</td>'
      +'<td><code style="font-size:11px;background:var(--warm);padding:2px 7px">'+c.slug+'</code></td>'
      +'<td>'+count+' products</td>'
      +'<td><span class="td-badge '+visClass+'">'+visLabel+'</span></td>'
      +'<td><div class="td-actions" style="justify-content:flex-end">'
        +'<button class="btn btn-outline btn-sm" onclick="editCat('+c.id+')"><i class="fas fa-pen"></i></button>'
        +'<button class="btn btn-outline btn-sm" onclick="toggleCatVisibility('+c.id+')"><i class="fas fa-eye'+eyeIcon+'"></i></button>'
      +'</div></td>'
      +'</tr>';
  }).join('');
}
function openCatModal(id=null){
  const isEdit=id!=null;
  document.getElementById('editCatId').value=id||'';
  document.getElementById('catModalTitle').innerHTML=isEdit?'Edit <em>Category</em>':'Add <em>Category</em>';
  if(isEdit){
    const c=getCats().find(x=>x.id===id);
    if(!c)return;
    document.getElementById('cName').value=c.name;
    document.getElementById('cSlug').value=c.slug;
    document.getElementById('cIcon').value=c.icon;
    document.getElementById('cDesc').value=c.desc;
    document.getElementById('cVisible').checked=c.visible;
  } else {
    ['cName','cSlug','cIcon','cDesc'].forEach(id=>document.getElementById(id).value='');
    document.getElementById('cVisible').checked=true;
  }
  document.getElementById('catOverlay').classList.add('open');
  document.body.style.overflow='hidden';
}
function editCat(id){openCatModal(id);}
function closeCatModal(e){if(e.target===document.getElementById('catOverlay'))closeCatModalBtn();}
function closeCatModalBtn(){document.getElementById('catOverlay').classList.remove('open');document.body.style.overflow='';}
function saveCat(){
  const name=document.getElementById('cName').value.trim();
  const slug=document.getElementById('cSlug').value.trim().toLowerCase();
  if(!name||!slug){toast('Name and slug are required');return;}
  const cats=getCats();
  const editId=parseInt(document.getElementById('editCatId').value)||null;
  const newCat={id:editId||(Math.max(0,...cats.map(c=>c.id))+1),name,slug,icon:document.getElementById('cIcon').value||'fas fa-gem',desc:document.getElementById('cDesc').value,visible:document.getElementById('cVisible').checked};
  if(editId){const idx=cats.findIndex(c=>c.id===editId);if(idx>-1)cats[idx]=newCat;}
  else cats.push(newCat);
  saveCats(cats);
  closeCatModalBtn();
  renderCats();
  toast(editId?'Category updated ✓':'Category added ✓');
}
function toggleCatVisibility(id){
  const cats=getCats();
  const c=cats.find(x=>x.id===id);
  if(c){c.visible=!c.visible;saveCats(cats);renderCats();toast(c.visible?'Category visible':'Category hidden');}
}

/* ══ ORDERS — filter (rows already rendered by JSP) ══ */
function filterOrders(){
  const q      = (document.getElementById('orderSearch').value||'').toLowerCase();
  const status = document.getElementById('orderStatusFilter').value;
  const pay    = document.getElementById('orderPayFilter').value;
  let shown = 0;
  document.querySelectorAll('.order-row').forEach(row=>{
    const matchQ = !q || row.dataset.search.includes(q);
    const matchS = status==='ALL' || row.dataset.status===status;
    const matchP = pay==='ALL' || row.dataset.pay===pay;
    const show   = matchQ && matchS && matchP;
    row.style.display = show ? '' : 'none';
    if(show) shown++;
  });
  const el = document.getElementById('orderShownCount');
  if(el) el.textContent = shown;
}

/* ══ ORDER DETAIL MODAL ══ */
let _currentOrderId = '';
function openOrderDetail(orderId,name,email,phone,city,state,payment,subtotal,gst,total,status,date,itemsJson){
  _currentOrderId = orderId;
  document.getElementById('omOrderId').textContent    = orderId;
  document.getElementById('omName').textContent       = name;
  document.getElementById('omEmail').textContent      = email;
  document.getElementById('omPhone').textContent      = phone;
  document.getElementById('omLocation').textContent   = city + ', ' + state;
  document.getElementById('omPayment').innerHTML      = '<span class="pay-badge">'+payment+'</span>';
  document.getElementById('omDate').textContent       = date;
  document.getElementById('omSubtotal').textContent   = parseFloat(subtotal).toLocaleString('en-IN',{minimumFractionDigits:2});
  document.getElementById('omGst').textContent        = parseFloat(gst).toLocaleString('en-IN',{minimumFractionDigits:2});
  document.getElementById('omTotal').textContent      = parseFloat(total).toLocaleString('en-IN',{minimumFractionDigits:2});
  document.getElementById('omStatusSelect').value     = status;
  document.getElementById('omStatusMsg').style.display = 'none';

  /* parse items_json */
  const tbody = document.getElementById('omItemsBody');
  try {
    const items = JSON.parse(itemsJson);
    if(Array.isArray(items) && items.length > 0){
      tbody.innerHTML = items.map(it=>{
        const name  = it.name  || it.productName || 'Item';
        const qty   = it.qty   || it.quantity    || 1;
        const price = parseFloat(it.price || it.unitPrice || 0);
        const sub   = (price * qty).toLocaleString('en-IN',{minimumFractionDigits:2});
        return '<tr>'
          +'<td>'+name+'</td>'
          +'<td>'+qty+'</td>'
          +'<td>₹'+price.toLocaleString('en-IN',{minimumFractionDigits:2})+'</td>'
          +'<td>₹'+sub+'</td>'
          +'</tr>';
      }).join('');
    } else {
      tbody.innerHTML = '<tr><td colspan="4" style="color:var(--muted);text-align:center;padding:14px">No item details available</td></tr>';
    }
  } catch(e){
    tbody.innerHTML = '<tr><td colspan="4" style="color:var(--muted);font-size:11px;padding:10px">'+itemsJson+'</td></tr>';
  }

  document.getElementById('orderDetailOverlay').classList.add('open');
  document.body.style.overflow='hidden';
}
function closeOrderDetail(){
  document.getElementById('orderDetailOverlay').classList.remove('open');
  document.body.style.overflow='';
}
function submitOrderStatus(){
  const status = document.getElementById('omStatusSelect').value;
  fetch('admin.jsp?_action=updateOrderStatus', {
    method:'POST',
    headers:{'Content-Type':'application/x-www-form-urlencoded'},
    body:'orderId='+encodeURIComponent(_currentOrderId)+'&status='+encodeURIComponent(status)
  }).then(r=>r.text()).then(txt=>{
    if(txt.trim()==='OK'){
      /* update badge in table row */
      document.querySelectorAll('.order-row').forEach(row=>{
        if(row.dataset.search && row.querySelector('strong') &&
           row.querySelector('strong').textContent.trim()===_currentOrderId){
          row.dataset.status = status;
          const badge = row.querySelector('.os-badge');
          if(badge){
            badge.className = 'os-badge os-'+status;
            badge.childNodes[badge.childNodes.length-1].textContent = status;
          }
        }
      });
      const msg = document.getElementById('omStatusMsg');
      msg.style.display='inline';
      setTimeout(()=>{ msg.style.display='none'; },2500);
      toast('Order '+_currentOrderId+' → '+status+' ✓');
    } else {
      toast('Update failed: '+txt);
    }
  }).catch(()=>toast('Network error — check server'));
}

/* ══ USERS — filter ══ */
function filterUsers(){
  const q      = (document.getElementById('userSearch').value||'').toLowerCase();
  const status = document.getElementById('userStatusFilter').value;
  let shown = 0;
  document.querySelectorAll('.user-row').forEach(row=>{
    const matchQ = !q || row.dataset.search.includes(q);
    const matchS = status==='ALL' || row.dataset.active===status;
    const show   = matchQ && matchS;
    row.style.display = show ? '' : 'none';
    if(show) shown++;
  });
  const el = document.getElementById('userShownCount');
  if(el) el.textContent = shown;
}

function toggleUserStatus(userId, isActive, btn){
  const label = isActive==='1' ? 'enable' : 'disable';
  if(!confirm('Are you sure you want to '+label+' this user?')) return;
  fetch('admin.jsp?_action=toggleUser', {
    method:'POST',
    headers:{'Content-Type':'application/x-www-form-urlencoded'},
    body:'userId='+encodeURIComponent(userId)+'&isActive='+encodeURIComponent(isActive)
  }).then(r=>r.text()).then(txt=>{
    if(txt.trim()==='OK'){
      const row   = btn.closest('tr');
      row.dataset.active = isActive;
      /* flip badge */
      const badge = row.querySelector('.td-badge');
      if(isActive==='1'){
        badge.className='td-badge user-active'; badge.textContent='Active';
        btn.innerHTML='<i class="fas fa-ban"></i> Disable';
        btn.className='btn btn-danger btn-sm';
        btn.setAttribute('onclick',"toggleUserStatus('"+userId+"','0',this)");
      } else {
        badge.className='td-badge user-inactive'; badge.textContent='Disabled';
        btn.innerHTML='<i class="fas fa-check"></i> Enable';
        btn.className='btn btn-gold btn-sm';
        btn.setAttribute('onclick',"toggleUserStatus('"+userId+"','1',this)");
      }
      toast('User '+(isActive==='1'?'enabled':'disabled')+' ✓');
    } else {
      toast('Failed: '+txt);
    }
  }).catch(()=>toast('Network error'));
}

/* ══ ORDERS (old dummy renderOrders kept for reference — no longer used) ══ */
function renderOrders(){ /* DB rows already rendered server-side */ }

/* ══ COUPONS ══ */
function renderCoupons(){
  const coupons=getCoupons();
  document.getElementById('couponsTableBody').innerHTML = coupons.map(function(c){
    var typeStr   = c.type==='percent' ? '%' : '&#8377;';
    var valStr    = c.type==='percent' ? c.value+'%' : '&#8377;'+c.value;
    var minStr    = '&#8377;'+(c.min||0).toLocaleString('en-IN');
    var stClass   = c.active?'active':'draft';
    var stLabel   = c.active?'Active':'Inactive';
    var togIcon   = c.active?'on':'off';
    return '<tr>'
      +'<td><code style="font-size:12px;background:var(--warm);padding:2px 10px;letter-spacing:2px;font-weight:600">'+c.code+'</code></td>'
      +'<td>'+typeStr+' off</td>'
      +'<td><strong>'+valStr+'</strong></td>'
      +'<td>'+minStr+'</td>'
      +'<td>'+c.used+' times</td>'
      +'<td style="color:var(--muted)">'+c.expiry+'</td>'
      +'<td><span class="td-badge '+stClass+'">'+stLabel+'</span></td>'
      +'<td><div class="td-actions" style="justify-content:flex-end">'
        +'<button class="btn btn-outline btn-sm" onclick="toggleCoupon('+c.id+')"><i class="fas fa-toggle-'+togIcon+'"></i></button>'
        +'<button class="btn btn-danger btn-sm" onclick="deleteCoupon('+c.id+')"><i class="fas fa-trash"></i></button>'
      +'</div></td>'
      +'</tr>';
  }).join('');
}
function openCouponModal(){ document.getElementById('couponOverlay').classList.add('open'); document.body.style.overflow='hidden'; }
function closeCouponModal(e){ if(e.target===document.getElementById('couponOverlay'))closeCouponModalBtn(); }
function closeCouponModalBtn(){ document.getElementById('couponOverlay').classList.remove('open'); document.body.style.overflow=''; }
function saveCoupon(){
  const code=document.getElementById('cpCode').value.trim().toUpperCase();
  const val=parseFloat(document.getElementById('cpVal').value);
  if(!code||!val){toast('Code and value are required');return;}
  const coupons=getCoupons();
  coupons.push({id:Date.now(),code,type:document.getElementById('cpType').value,value:val,min:parseFloat(document.getElementById('cpMin').value)||0,used:0,expiry:document.getElementById('cpExpiry').value||'No expiry',active:document.getElementById('cpActive').checked});
  saveCoupons(coupons); closeCouponModalBtn(); renderCoupons(); toast('Coupon created ✓');
}
function toggleCoupon(id){ const c=getCoupons(); const cp=c.find(x=>x.id===id); if(cp){cp.active=!cp.active;saveCoupons(c);renderCoupons();toast(cp.active?'Coupon activated':'Coupon deactivated');} }
function deleteCoupon(id){ const c=getCoupons().filter(x=>x.id!==id); saveCoupons(c); renderCoupons(); toast('Coupon deleted'); }

/* ══ INVENTORY ══ */
function renderInventory(){
  const products=getProducts();
  document.getElementById('inventoryTableBody').innerHTML = products.map(p=>{
    const s=p.stock<=0?'out':p.stock<=3?'low':'ok';
    const label=s==='out'?'Out of Stock':s==='low'?'Low Stock':'In Stock';
    const cl=s==='out'||s==='low'?'low':'active';
    var ci = CAT_ICONS[p.category]||'fas fa-gem';
    return '<tr>'
      +'<td class="td-name">'+p.name+'</td>'
      +'<td><span class="td-cat"><i class="'+ci+'"></i> '+p.category+'</span></td>'
      +'<td><strong style="font-size:16px">'+p.stock+'</strong></td>'
      +'<td style="color:var(--muted)">5 units</td>'
      +'<td><span class="td-badge '+cl+'">'+label+'</span></td>'
      +'<td><div class="td-actions" style="justify-content:flex-end;gap:6px">'
        +'<input type="number" min="0" value="'+p.stock+'" style="width:70px;padding:5px 8px;border:1px solid var(--border);font-family:inherit;font-size:12px" id="inv_'+p.id+'">'
        +'<button class="btn btn-outline btn-sm" onclick="updateStock('+p.id+')"><i class="fas fa-save"></i></button>'
      +'</div></td>'
      +'</tr>';
  }).join('');
}
function updateStock(id){
  const val=parseInt(document.getElementById('inv_'+id).value);
  if(isNaN(val)||val<0)return;
  const products=getProducts(); const p=products.find(x=>x.id===id);
  if(p){p.stock=val;saveProducts(products);renderInventory();toast('Stock updated ✓');}
}

/* ══ DASHBOARD COUNTS ══ */
function refreshDashboardCounts(){
  const products=getProducts();
  const counts={rings:0,necklaces:0,earrings:0,bracelets:0};
  products.forEach(p=>{ if(counts[p.category]!==undefined) counts[p.category]++; });
  document.getElementById('dashRingCount').textContent = counts.rings+' products';
  document.getElementById('dashNeckCount').textContent = counts.necklaces+' products';
  document.getElementById('dashEarCount').textContent  = counts.earrings+' products';
  document.getElementById('dashBracCount').textContent = counts.bracelets+' products';
  document.getElementById('sbProductCount').textContent= products.length;
  document.getElementById('statProducts').textContent  = products.length;
}

/* ══ ACTIVITY FEED ══ */
function addActivity(type, name){
  const feed=document.getElementById('activityFeed');
  if(!feed)return;
  const icons={add:'fas fa-plus',edit:'fas fa-pen',delete:'fas fa-trash'};
  const dotCls={add:'dot-add',edit:'dot-edit',delete:'dot-delete'};
  var msgs={add:'Product added &#8212; <strong>'+name+'</strong>',edit:'Product updated &#8212; <strong>'+name+'</strong>',delete:'Product removed &#8212; <strong>'+name+'</strong>'};
  const item=document.createElement('div'); item.className='activity-item';
  item.innerHTML='<div class="activity-dot '+dotCls[type]+'"><i class="'+icons[type]+'"></i></div><div><div class="activity-text">'+msgs[type]+'</div><div class="activity-time">Just now</div></div>';
  feed.prepend(item);
  if(feed.children.length>5) feed.lastElementChild.remove();
}

/* ══ HELPERS ══ */
function updateCharCount(inputId, countId, max){
  const len=document.getElementById(inputId).value.length;
  document.getElementById(countId).textContent=len;
}
function previewImg(input){
  const row=document.getElementById('imgPreviewRow');
  row.innerHTML='';
  if(input.files&&input.files[0]){
    const url=URL.createObjectURL(input.files[0]);
    const img=document.createElement('img');
    img.src=url; img.style.cssText='width:70px;height:70px;object-fit:cover;border:1px solid var(--border)';
    row.appendChild(img);
  }
}
function toast(msg){
  const t=document.getElementById('adminToast');
  document.getElementById('adminToastMsg').textContent=msg;
  t.classList.add('on'); setTimeout(()=>t.classList.remove('on'),2800);
}

/* ══ INIT ══ */
refreshDashboardCounts();

/* ══ LOGIN HELPERS ══ */
function toggleLoginPass(){
  var i=document.getElementById('loginPassInput');
  var e=document.getElementById('loginEyeIcon');
  if(!i)return;
  if(i.type==='password'){i.type='text';e.className='fas fa-eye-slash';}
  else{i.type='password';e.className='far fa-eye';}
}
</script>
<form id="productForm" method="POST" action="SaveProductServlet" enctype="multipart/form-data" style="display:none">
  <input type="hidden" name="editProductId" id="hEditId">
  <input type="hidden" name="fName"     id="hName">
  <input type="hidden" name="fBrand"    id="hBrand">
  <input type="hidden" name="fCategory" id="hCategory">
  <input type="hidden" name="fAttr"     id="hAttr">
  <input type="hidden" name="fBadge"    id="hBadge">
  <input type="hidden" name="fPrice"    id="hPrice">
  <input type="hidden" name="fOriginal" id="hOriginal">
  <input type="hidden" name="fStock"    id="hStock">
  <input type="hidden" name="fDesc"     id="hDesc">
  <input type="hidden" name="fActive"   id="hActive">
  <input type="hidden" name="fFeatured" id="hFeatured">
  <input type="hidden" name="fNewIn"    id="hNewIn">
  <!-- real file input that the servlet reads -->
  <input type="file"   name="imgFile"   id="hImgFile" accept="image/*">
</form>
</body>
</html>
