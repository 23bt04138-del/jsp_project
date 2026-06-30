<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="navbar.jsp" %>
<%!
  // Basic HTML-escape so product names/descriptions from the DB can't break the page or inject HTML
  private String esc(String s){
    if(s==null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;").replace("'","&#39;");
  }
%>
<%
  String cat = request.getParameter("cat");
  if (cat == null || cat.trim().isEmpty()) cat = "rings";
  cat = cat.toLowerCase().trim();

  String pageTitle    = "Products";
  String catLabel     = "Fine Jewellery";
  String catIcon      = "fas fa-gem";
  String filterType   = "metal";
  String filterLabel  = "Metal";
  String designCount  = "100+";
  String noResultsMsg = "No products match these filters — try widening your selection.";

  switch(cat){
    case "rings":
      pageTitle="Rings"; catLabel="Rings"; catIcon="fas fa-ring";
      filterType="metal"; filterLabel="Metal"; designCount="240+";
      noResultsMsg="No rings match these filters — try widening your price or metal selection.";
      break;
    case "necklaces":
      pageTitle="Necklaces"; catLabel="Necklaces"; catIcon="fas fa-gem";
      filterType="style"; filterLabel="Style"; designCount="310+";
      noResultsMsg="No necklaces match these filters — try widening your price or style selection.";
      break;
    case "earrings":
      pageTitle="Earrings"; catLabel="Earrings"; catIcon="fas fa-star";
      filterType="style"; filterLabel="Style"; designCount="420+";
      noResultsMsg="No earrings match these filters — try widening your price or style selection.";
      break;
    case "bracelets":
      pageTitle="Bracelets"; catLabel="Bracelets"; catIcon="fas fa-circle-notch";
      filterType="type"; filterLabel="Type"; designCount="180+";
      noResultsMsg="No bracelets match these filters — try widening your price or type selection.";
      break;
  }

  /* ═══════════════════════════════════════════════
     FETCH ADMIN-ADDED PRODUCTS FOR THIS CATEGORY
  ═══════════════════════════════════════════════ */
  final String DB_URL  = "jdbc:mysql://localhost:3306/lumiere_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
  final String DB_USER = "root";
  final String DB_PASS = "urooz@003";

  List<Map<String,String>> dbProducts = new ArrayList<>();
  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    PreparedStatement ps = conn.prepareStatement(
      "SELECT id, name, brand, attr, badge, price, original_price, " +
      "description, image_url FROM products " +
      "WHERE category = ? AND is_active = 1 ORDER BY created_at DESC"
    );
    ps.setString(1, cat);
    ResultSet rs = ps.executeQuery();
    while(rs.next()){
      Map<String,String> row = new LinkedHashMap<>();
      row.put("name",     rs.getString("name"));
      row.put("brand",    rs.getString("brand")       != null ? rs.getString("brand")       : "");
      row.put("attr",     rs.getString("attr")        != null ? rs.getString("attr")        : "");
      row.put("badge",    rs.getString("badge")       != null ? rs.getString("badge")       : "");
      row.put("price",    String.valueOf(rs.getDouble("price")));
      row.put("original", String.valueOf(rs.getDouble("original_price")));
      row.put("desc",     rs.getString("description") != null ? rs.getString("description") : "");
      row.put("image",    rs.getString("image_url")   != null ? rs.getString("image_url")   : "");
      dbProducts.add(row);
    }
    rs.close(); ps.close(); conn.close();
  } catch(Exception ex){
    // Don't break the storefront for customers if DB is briefly unavailable
    System.out.println("product.jsp DB fetch error: " + ex.getMessage());
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%= pageTitle %> — LUMIÈRE Fine Jewellery</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#18160F;
  --gold:#A8834A;
  --gold-lt:#C9A96E;
  --stone:#F7F4EF;
  --warm:#EDE8DF;
  --muted:#8A8278;
  --border:rgba(168,131,74,0.18);
  --white:#FFFFFF;
}
html{scroll-behavior:smooth}
body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);overflow-x:hidden;font-size:14px}

/* ── NAVBAR ── */
.navbar{position:sticky;top:0;z-index:999;background:var(--stone);border-bottom:1px solid var(--border);transition:box-shadow .2s}
.nav-inner{max-width:1100px;margin:0 auto;display:flex;align-items:center;padding:0 32px;height:72px;gap:32px}
.logo{font-family:'Cormorant Garamond',serif;font-size:28px;font-weight:300;letter-spacing:9px;color:var(--ink);text-decoration:none;text-transform:uppercase;flex-shrink:0}
.logo em{color:var(--gold);font-style:normal}
.nav-links{display:flex;gap:24px;flex:1}
.nav-link{font-size:12px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);text-decoration:none;position:relative;white-space:nowrap;transition:color .2s}
.nav-link::after{content:'';position:absolute;bottom:-3px;left:0;right:0;height:1px;background:var(--gold);transform:scaleX(0);transition:transform .25s}
.nav-link:hover{color:var(--ink)}.nav-link:hover::after{transform:scaleX(1)}
.nav-link.active{color:var(--gold)}.nav-link.active::after{transform:scaleX(1)}
.nav-right{display:flex;align-items:center;gap:20px;margin-left:auto}
.nav-icon{color:var(--muted);font-size:18px;cursor:pointer;text-decoration:none;position:relative;transition:color .2s}
.nav-icon:hover{color:var(--gold)}
.cart-badge{position:absolute;top:-6px;right:-7px;background:var(--gold);color:var(--ink);font-size:9px;font-weight:600;border-radius:50%;width:16px;height:16px;display:flex;align-items:center;justify-content:center}
.nav-auth{display:flex;align-items:center;gap:14px;margin-left:6px;padding-left:18px;border-left:1px solid var(--border)}
.nav-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none;transition:color .2s}
.nav-auth-link:hover{color:var(--gold)}
.nav-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:9px 20px;text-decoration:none;transition:background .2s}
.nav-auth-btn:hover{background:var(--gold-lt)}
.nav-hamburger{display:none;flex-direction:column;gap:5px;background:none;border:none;cursor:pointer;padding:6px;margin-left:auto}
.nav-hamburger span{display:block;width:22px;height:1.5px;background:var(--ink);transition:all .25s}
.nav-hamburger.open span:nth-child(1){transform:translateY(6.5px) rotate(45deg)}
.nav-hamburger.open span:nth-child(2){opacity:0}
.nav-hamburger.open span:nth-child(3){transform:translateY(-6.5px) rotate(-45deg)}
.nav-drawer{display:none;flex-direction:column;background:var(--stone);border-top:1px solid var(--border);padding:20px 32px 28px}
.nav-drawer.open{display:flex}
.drawer-link{font-size:13px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);text-decoration:none;padding:10px 0;border-bottom:1px solid var(--border)}
.drawer-link:last-of-type{border-bottom:none}
.drawer-link.active,.drawer-link:hover{color:var(--gold)}
.drawer-auth{display:flex;gap:16px;padding-top:20px;align-items:center}
.drawer-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none}
.drawer-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:9px 18px;text-decoration:none}

/* ── BREADCRUMB + HEADER ── */
.wrap{max-width:1100px;margin:0 auto;padding:0 32px}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.page-header{padding:14px 0 22px;border-bottom:1px solid var(--border);display:flex;align-items:flex-end;gap:20px}
.page-header-left{flex:1}
.page-title{font-family:'Cormorant Garamond',serif;font-size:clamp(30px,4vw,44px);font-weight:300;color:var(--ink)}
.page-sub{font-size:12px;color:var(--muted);margin-top:6px;letter-spacing:.5px}
.cat-tabs{display:flex;gap:0;border:1px solid var(--border);overflow:hidden}
.cat-tab{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);background:var(--white);border:none;padding:10px 18px;cursor:pointer;font-family:inherit;text-decoration:none;white-space:nowrap;border-right:1px solid var(--border);transition:all .2s}
.cat-tab:last-child{border-right:none}
.cat-tab:hover{color:var(--ink);background:var(--warm)}
.cat-tab.active{background:var(--gold);color:var(--white)}

/* ── FILTER BAR ── */
.filter-bar{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:16px;padding:20px 0;border-bottom:1px solid var(--border);margin-bottom:28px}
.filter-groups{display:flex;flex-wrap:wrap;gap:18px;align-items:center}
.filter-group{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.filter-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-right:2px}
.filter-chip{background:var(--white);border:1px solid var(--border);padding:7px 14px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--ink);cursor:pointer;font-family:inherit;transition:all .2s}
.filter-chip:hover{border-color:var(--gold)}
.filter-chip.active{background:var(--ink);color:var(--white);border-color:var(--ink)}
.sort-select{background:var(--white);border:1px solid var(--border);padding:8px 12px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--ink);cursor:pointer;font-family:inherit}

/* ── PRODUCTS GRID ── */
.pcard-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
  display: block;
}
.pcard:hover .pcard-img img {
  transform: scale(1.06);
}
.products-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;padding-bottom:64px}
.pcard{cursor:pointer;position:relative}
.pcard.hidden{display:none}
.pcard-img{background:var(--warm);border:1px solid var(--border);position:relative;overflow:hidden;margin-bottom:12px;aspect-ratio:1/1.1}
.pcard-img-inner{width:100%;height:100%;display:flex;align-items:center;justify-content:center;font-size:52px;color:var(--gold);opacity:.32;transition:all .4s}
.pcard:hover .pcard-img-inner{opacity:.55;transform:scale(1.06)}
.badge{position:absolute;top:10px;left:10px;background:var(--gold);color:var(--white);font-size:9px;font-weight:500;letter-spacing:1px;text-transform:uppercase;padding:3px 8px;z-index:2}
.badge.new-badge{background:var(--ink)}
.wish-btn{position:absolute;top:10px;right:10px;width:30px;height:30px;background:var(--white);border:1px solid var(--border);border-radius:50%;display:flex;align-items:center;justify-content:center;cursor:pointer;font-size:13px;color:var(--muted);transition:all .2s;z-index:2}
.wish-btn:hover,.wish-btn.on{color:var(--gold);border-color:var(--gold)}
.quick-add{position:absolute;bottom:0;left:0;right:0;background:var(--ink);color:var(--white);text-align:center;font-size:10px;letter-spacing:2px;text-transform:uppercase;padding:10px;transform:translateY(100%);transition:transform .3s;z-index:2;border:none;cursor:pointer;width:100%;font-family:inherit}
.pcard:hover .quick-add{transform:translateY(0)}
.p-brand{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:4px}
.p-name{font-family:'Cormorant Garamond',serif;font-size:16px;font-weight:400;color:var(--ink);margin-bottom:6px;line-height:1.3}
.p-price{display:flex;align-items:center;gap:8px}
.price-now{font-size:14px;font-weight:500;color:var(--ink)}
.price-was{font-size:12px;text-decoration:line-through;color:var(--muted)}
.price-off{font-size:11px;color:#b33a2e;font-weight:500}
.no-results{display:none;text-align:center;padding:70px 0;color:var(--muted);font-size:13px}
.no-results i{display:block;font-size:28px;color:var(--border);margin-bottom:14px}

/* ── FOOTER ── */
.footer{background:#110e09;color:rgba(247,244,239,.45);padding:28px 32px}
.footer-row{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:16px}
.footer-logo{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;letter-spacing:5px;color:var(--stone);text-decoration:none}
.footer-logo em{color:var(--gold);font-style:normal}
.footer-links{display:flex;gap:18px;flex-wrap:wrap}
.footer-links a{font-size:11px;color:rgba(247,244,239,.4);text-decoration:none}
.footer-links a:hover{color:var(--gold)}
.footer-copy{font-size:11px;color:rgba(247,244,239,.3)}

/* ── TOAST ── */
.toast{position:fixed;bottom:22px;right:22px;background:var(--ink);color:var(--stone);padding:11px 18px;border-left:2px solid var(--gold);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s}
.toast.on{transform:translateY(0);opacity:1}
.toast i{color:var(--gold);font-size:13px}

/* ── PRODUCT MODAL ── */
.modal-overlay{position:fixed;inset:0;background:rgba(24,22,15,.55);z-index:2000;display:flex;align-items:center;justify-content:center;padding:20px;opacity:0;pointer-events:none;transition:opacity .3s}
.modal-overlay.open{opacity:1;pointer-events:all}
.modal{background:var(--stone);width:100%;max-width:860px;max-height:90vh;overflow-y:auto;position:relative;transform:translateY(20px);transition:transform .3s}
.modal-overlay.open .modal{transform:translateY(0)}
.modal-close{position:sticky;top:0;float:right;margin:16px 16px 0 0;background:var(--ink);border:none;color:var(--stone);width:32px;height:32px;font-size:16px;cursor:pointer;display:flex;align-items:center;justify-content:center;z-index:10}
.modal-close:hover{background:var(--gold)}
.modal-body{padding:32px;clear:both}
.modal-product{display:flex;gap:24px;margin-bottom:28px;padding-bottom:28px;border-bottom:1px solid var(--border)}
.modal-product-icon{width:100px;height:100px;background:var(--warm);border:1px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:40px;color:var(--gold);opacity:.5;flex-shrink:0}
.modal-product-info{flex:1}
.modal-product-brand{font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);margin-bottom:4px}
.modal-product-name{font-family:'Cormorant Garamond',serif;font-size:22px;font-weight:300;color:var(--ink);margin-bottom:8px}
.modal-product-price{font-size:18px;font-weight:500;color:var(--ink);margin-bottom:14px}
.modal-product-price span{font-size:13px;text-decoration:line-through;color:var(--muted);margin-left:8px}
.modal-actions{display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.modal-add-btn{background:var(--gold);color:var(--white);border:none;padding:11px 28px;font-size:10px;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s}
.modal-add-btn:hover{background:var(--gold-lt)}
.modal-wish-btn{background:var(--white);border:1px solid var(--border);padding:10px 16px;font-size:14px;color:var(--muted);cursor:pointer;transition:all .2s;display:flex;align-items:center;gap:7px;font-family:inherit;font-size:10px;letter-spacing:1.5px;text-transform:uppercase}
.modal-wish-btn:hover{border-color:var(--gold);color:var(--gold)}
.modal-wish-btn.on{border-color:var(--gold);color:var(--gold)}
.modal-wish-btn.on i{font-weight:900}
.modal-size-title{font-size:10px;letter-spacing:3px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:6px}
.modal-section-heading{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--ink);margin-bottom:18px}
.modal-section-heading em{font-style:italic;color:var(--gold)}
.modal-calc{background:var(--white);border:1px solid var(--border);padding:20px;margin-bottom:20px}
.calc-row{display:flex;gap:16px;flex-wrap:wrap;align-items:flex-end}
.calc-group{display:flex;flex-direction:column;gap:5px}
.calc-group label{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted)}
.calc-input{background:var(--stone);border:1px solid var(--border);padding:9px 12px;font-size:13px;color:var(--ink);font-family:inherit;width:130px}
.calc-units{display:flex}
.calc-unit-btn{background:var(--stone);border:1px solid var(--border);padding:9px 13px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);cursor:pointer;font-family:inherit;transition:all .2s}
.calc-unit-btn.active{background:var(--ink);color:var(--white);border-color:var(--ink)}
.calc-result{background:var(--warm);border:1px solid var(--border);border-left:3px solid var(--gold);padding:12px 18px;min-width:180px}
.calc-result-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:4px}
.calc-result-value{font-family:'Cormorant Garamond',serif;font-size:24px;font-weight:300;color:var(--gold)}
.calc-result-sub{font-size:10px;color:var(--muted);margin-top:2px}
.modal-tip{background:var(--warm);border-left:3px solid var(--gold);padding:14px 18px;margin-bottom:20px;font-size:12px;color:var(--muted);line-height:1.7}
.modal-tip strong{color:var(--ink);font-weight:500}
.modal-table-wrap{overflow-x:auto;margin-bottom:8px}
.modal-table-wrap table{width:100%;border-collapse:collapse;font-size:12px}
.modal-table-wrap thead tr{background:var(--ink)}
.modal-table-wrap thead th{color:var(--white);font-size:10px;letter-spacing:1.5px;text-transform:uppercase;font-weight:500;padding:10px 14px;text-align:left;white-space:nowrap}
.modal-table-wrap tbody tr{border-bottom:1px solid var(--border)}
.modal-table-wrap tbody tr:nth-child(even){background:var(--white)}
.modal-table-wrap tbody tr:hover{background:var(--warm)}
.modal-table-wrap tbody td{padding:9px 14px;color:var(--ink);white-space:nowrap}
.modal-table-wrap tbody td:first-child{font-weight:500;color:var(--gold)}
.modal-table-wrap .hl td:first-child{color:var(--ink)}
.modal-table-wrap .hl{background:rgba(168,131,74,.07)!important}
.modal-lengths{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:20px}
.modal-len-card{background:var(--white);border:1px solid var(--border);padding:16px 12px;text-align:center;cursor:pointer;transition:all .2s}
.modal-len-card:hover,.modal-len-card.sel{border-color:var(--gold);background:var(--warm)}
.modal-len-name{font-family:'Cormorant Garamond',serif;font-size:16px;color:var(--ink);margin-bottom:2px}
.modal-len-cm{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--gold);margin-bottom:6px}
.modal-len-desc{font-size:11px;color:var(--muted);line-height:1.5}
.modal-earring-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin-bottom:20px}
.modal-earring-card{background:var(--white);border:1px solid var(--border);padding:16px;display:flex;gap:12px;align-items:flex-start}
.modal-earring-icon{font-size:22px;color:var(--gold);opacity:.7;flex-shrink:0;margin-top:2px}
.modal-earring-type{font-family:'Cormorant Garamond',serif;font-size:15px;color:var(--ink);margin-bottom:3px}
.modal-earring-detail{font-size:11px;color:var(--muted);line-height:1.6}
.modal-guide-link{display:inline-flex;align-items:center;gap:8px;font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--gold);text-decoration:none;font-weight:500;border-bottom:1px solid var(--border);padding-bottom:2px;margin-top:8px}
.modal-guide-link:hover{border-color:var(--gold)}

@media(max-width:600px){
  .modal-product{flex-direction:column}
  .modal-lengths{grid-template-columns:repeat(2,1fr)}
  .modal-earring-grid{grid-template-columns:1fr}
  .calc-row{flex-direction:column}
}
@media(max-width:1024px){.products-grid{grid-template-columns:repeat(3,1fr)}}
@media(max-width:768px){
  .nav-links,.nav-right .nav-icon,.nav-auth{display:none!important}
  .nav-hamburger{display:flex}
  .logo{font-size:19px;letter-spacing:4px}
  .wrap{padding:0 16px}
  .page-header{flex-direction:column;align-items:flex-start;gap:14px}
  .cat-tabs{flex-wrap:wrap}
  .filter-bar{flex-direction:column;align-items:flex-start}
  .products-grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .footer-row{flex-direction:column;text-align:center}
}
</style>
</head>
<body>

<!-- ══ NAVBAR ══ -->


<!-- ══ BREADCRUMB ══ -->
<div class="wrap">
  <div class="breadcrumb">
    <a href="index.jsp">Home</a> /
    <a href="categories.jsp">Collections</a> /
    <%= pageTitle %>
  </div>

  <!-- ══ PAGE HEADER + CATEGORY TABS ══ -->
  <div class="page-header">
    <div class="page-header-left">
      <h1 class="page-title"><%= pageTitle %></h1>
      <p class="page-sub"><span id="resultCount">—</span> of <%= designCount %> designs</p>
    </div>
    <div class="cat-tabs">
      <a href="product.jsp?cat=rings"     class="cat-tab <%= cat.equals("rings")     ? "active" : "" %>"><i class="fas fa-ring"></i> Rings</a>
      <a href="product.jsp?cat=necklaces" class="cat-tab <%= cat.equals("necklaces") ? "active" : "" %>"><i class="fas fa-gem"></i> Necklaces</a>
      <a href="product.jsp?cat=earrings"  class="cat-tab <%= cat.equals("earrings")  ? "active" : "" %>"><i class="fas fa-star"></i> Earrings</a>
      <a href="product.jsp?cat=bracelets" class="cat-tab <%= cat.equals("bracelets") ? "active" : "" %>"><i class="fas fa-circle-notch"></i> Bracelets</a>
    </div>
  </div>

  <!-- ══ FILTER BAR ══ -->
  <div class="filter-bar">
    <div class="filter-groups">
      <div class="filter-group">
        <span class="filter-label">Price</span>
        <button class="filter-chip active" data-min="0"     data-max="999999999" onclick="setPrice(this)">All</button>
        <button class="filter-chip"        data-min="0"     data-max="9999"      onclick="setPrice(this)">Under ₹10k</button>
        <button class="filter-chip"        data-min="10000" data-max="30000"     onclick="setPrice(this)">₹10k–₹30k</button>
        <button class="filter-chip"        data-min="30000" data-max="60000"     onclick="setPrice(this)">₹30k–₹60k</button>
        <button class="filter-chip"        data-min="60000" data-max="999999999" onclick="setPrice(this)">₹60k+</button>
      </div>
      <div class="filter-group" id="secondFilterGroup">
        <span class="filter-label"><%= filterLabel %></span>
        <%
          if(cat.equals("rings")){
        %>
        <button class="filter-chip active" data-attr="all"       onclick="setAttr(this)">All</button>
        <button class="filter-chip"        data-attr="gold"      onclick="setAttr(this)">Gold</button>
        <button class="filter-chip"        data-attr="silver"    onclick="setAttr(this)">Silver</button>
        <button class="filter-chip"        data-attr="platinum"  onclick="setAttr(this)">Platinum</button>
        <button class="filter-chip"        data-attr="rose-gold" onclick="setAttr(this)">Rose Gold</button>
        <%
          } else if(cat.equals("necklaces")){
        %>
        <button class="filter-chip active" data-attr="all"     onclick="setAttr(this)">All</button>
        <button class="filter-chip"        data-attr="pendant" onclick="setAttr(this)">Pendant</button>
        <button class="filter-chip"        data-attr="chain"   onclick="setAttr(this)">Chain</button>
        <button class="filter-chip"        data-attr="choker"  onclick="setAttr(this)">Choker</button>
        <button class="filter-chip"        data-attr="layered" onclick="setAttr(this)">Layered</button>
        <%
          } else if(cat.equals("earrings")){
        %>
        <button class="filter-chip active" data-attr="all"        onclick="setAttr(this)">All</button>
        <button class="filter-chip"        data-attr="stud"       onclick="setAttr(this)">Studs</button>
        <button class="filter-chip"        data-attr="drop"       onclick="setAttr(this)">Drop</button>
        <button class="filter-chip"        data-attr="hoop"       onclick="setAttr(this)">Hoops</button>
        <button class="filter-chip"        data-attr="chandelier" onclick="setAttr(this)">Chandelier</button>
        <%
          } else if(cat.equals("bracelets")){
        %>
        <button class="filter-chip active" data-attr="all"    onclick="setAttr(this)">All</button>
        <button class="filter-chip"        data-attr="tennis" onclick="setAttr(this)">Tennis</button>
        <button class="filter-chip"        data-attr="bangle" onclick="setAttr(this)">Bangle</button>
        <button class="filter-chip"        data-attr="cuff"   onclick="setAttr(this)">Cuff</button>
        <button class="filter-chip"        data-attr="charm"  onclick="setAttr(this)">Charm</button>
        <%
          }
        %>
      </div>
    </div>
    <select class="sort-select" onchange="sortProducts(this.value)">
      <option value="default">Sort: Recommended</option>
      <option value="price-asc">Price: Low to High</option>
      <option value="price-desc">Price: High to Low</option>
    </select>
  </div>

  <!-- ══ PRODUCTS GRID ══ -->
  <!-- ══ PRODUCTS GRID ══ -->
  <div class="products-grid" id="productsGrid">

    <%-- ═══════════════ RINGS ═══════════════ --%>
    <% if(cat.equals("rings")){ %>

    <div class="pcard" data-price="42500" data-attr="gold" data-order="1" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=400&q=80" alt="Éclat Solitaire Diamond Ring">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Éclat Solitaire Diamond Ring</div>
      <div class="p-price"><span class="price-now">₹42,500</span><span class="price-was">₹55,000</span><span class="price-off">23% off</span></div>
    </div>

    <div class="pcard" data-price="9800" data-attr="gold" data-order="2" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1603561591411-07134e71a2a9?w=400&q=80" alt="Stacking Ring Set">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Stacking Ring Set</div>
      <div class="p-price"><span class="price-now">₹9,800</span><span class="price-was">₹12,500</span><span class="price-off">22% off</span></div>
    </div>

    <div class="pcard" data-price="6200" data-attr="silver" data-order="3" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1583937443566-6fe1a1c6e400?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Pearl Halo Ring">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Pearl Halo Ring</div>
      <div class="p-price"><span class="price-now">₹6,200</span></div>
    </div>

    <div class="pcard" data-price="68000" data-attr="platinum" data-order="4" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1708739300121-b5a26a3a5928?q=80&w=715&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Étoile Platinum Band">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Étoile Platinum Band</div>
      <div class="p-price"><span class="price-now">₹68,000</span></div>
    </div>

    <div class="pcard" data-price="24900" data-attr="rose-gold" data-order="5" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1666082972600-eb7397a4f7c7?q=80&w=1063&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Vintage Rose Ring">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Vintage Rose Ring</div>
      <div class="p-price"><span class="price-now">₹24,900</span><span class="price-was">₹31,000</span><span class="price-off">20% off</span></div>
    </div>

    <div class="pcard" data-price="35500" data-attr="gold" data-order="6" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1664583266472-da537cae9c0c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDEzfHx8ZW58MHx8fHx8" alt="Sapphire Cocktail Ring">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Sapphire Cocktail Ring</div>
      <div class="p-price"><span class="price-now">₹35,500</span></div>
    </div>

    <div class="pcard" data-price="2400" data-attr="silver" data-order="7" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1595370269025-1f070ca29b81?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDEwNHx8fGVufDB8fHx8fA%3D%3D" alt="Minimalist Silver Band">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Minimalist Silver Band</div>
      <div class="p-price"><span class="price-now">₹2,400</span><span class="price-was">₹3,200</span><span class="price-off">25% off</span></div>
    </div>

    <div class="pcard" data-price="78000" data-attr="platinum" data-order="8" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1512163143273-bde0e3cc7407?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Eternity Diamond Band">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Eternity Diamond Band</div>
      <div class="p-price"><span class="price-now">₹78,000</span></div>
    </div>

    <%-- ═══════════════ NECKLACES ═══════════════ --%>
    <% } else if(cat.equals("necklaces")){ %>

    <div class="pcard" data-price="52000" data-attr="pendant" data-order="1" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://plus.unsplash.com/premium_photo-1681276170092-446cd1b5b32d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8bmVja2xhY2V8ZW58MHx8MHx8fDA%3D" alt="Lumière Diamond Pendant">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Lumière Diamond Pendant</div>
      <div class="p-price"><span class="price-now">₹52,000</span><span class="price-was">₹65,000</span><span class="price-off">20% off</span></div>
    </div>

    <div class="pcard" data-price="8500" data-attr="chain" data-order="2" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1708390307563-080a5bc126bf?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDN8fHxlbnwwfHx8fHw%3D" alt="Paperclip Chain Necklace">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Paperclip Chain Necklace</div>
      <div class="p-price"><span class="price-now">₹8,500</span><span class="price-was">₹11,000</span><span class="price-off">23% off</span></div>
    </div>

    <div class="pcard" data-price="27500" data-attr="choker" data-order="3" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/1200x/f3/ec/88/f3ec8847ae404a0a42a6a261c6cb3294.jpg" alt="Velvet Choker with Pearl Drop">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Velvet Choker with Pearl Drop</div>
      <div class="p-price"><span class="price-now">₹27,500</span></div>
    </div>

    <div class="pcard" data-price="74000" data-attr="pendant" data-order="4" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1705326452390-3ecf6070595f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDJ8fG5lY2tsYWNlfGVufDB8fDB8fHww" alt="Étoile Sapphire Pendant">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Étoile Sapphire Pendant</div>
      <div class="p-price"><span class="price-now">₹74,000</span></div>
    </div>

    <div class="pcard" data-price="5800" data-attr="chain" data-order="5" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1611085583191-a3b181a88401?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDN8fHxlbnwwfHx8fHw%3D" alt="Minimalist Rope Chain">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Minimalist Rope Chain</div>
      <div class="p-price"><span class="price-now">₹5,800</span><span class="price-was">₹7,500</span><span class="price-off">23% off</span></div>
    </div>

    <div class="pcard" data-price="39000" data-attr="layered" data-order="6" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/1200x/fe/b9/26/feb926bb1551fd4943ad3248bb4d6980.jpg" alt="Three-Layer Celestial Necklace">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Three-Layer Celestial Necklace</div>
      <div class="p-price"><span class="price-now">₹39,000</span><span class="price-was">₹48,000</span><span class="price-off">19% off</span></div>
    </div>

    <div class="pcard" data-price="18500" data-attr="choker" data-order="7" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/1200x/b9/79/ad/b979add22a74b1c810e38bee0116dfd3.jpg" alt="Diamond Tennis Choker">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Diamond Tennis Choker</div>
      <div class="p-price"><span class="price-now">₹18,500</span></div>
    </div>

    <div class="pcard" data-price="92000" data-attr="pendant" data-order="8" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/736x/04/c1/90/04c19015c7879e54a73c3ebdea5fbf3b.jpg" alt="Emerald & Diamond Drop Pendant">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Emerald &amp; Diamond Drop Pendant</div>
      <div class="p-price"><span class="price-now">₹92,000</span></div>
    </div>

    <div class="pcard" data-price="14200" data-attr="layered" data-order="9" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1589128777073-263566ae5e4d?w=400&q=80" alt="Dainty Star Layered Set">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Dainty Star Layered Set</div>
      <div class="p-price"><span class="price-now">₹14,200</span><span class="price-was">₹18,000</span><span class="price-off">21% off</span></div>
    </div>

    <%-- ═══════════════ EARRINGS ═══════════════ --%>
    <% } else if(cat.equals("earrings")){ %>

    <div class="pcard" data-price="38000" data-attr="stud" data-order="1" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=400&q=80" alt="Solitaire Diamond Studs">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Solitaire Diamond Studs</div>
      <div class="p-price"><span class="price-now">₹38,000</span><span class="price-was">₹48,000</span><span class="price-off">21% off</span></div>
    </div>

    <div class="pcard" data-price="6400" data-attr="hoop" data-order="2" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/736x/73/55/0c/73550ca82d57a1727ab4ac597f5bba3f.jpg" alt="Classic Huggie Hoops">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Classic Huggie Hoops</div>
      <div class="p-price"><span class="price-now">₹6,400</span><span class="price-was">₹8,200</span><span class="price-off">22% off</span></div>
    </div>

    <div class="pcard" data-price="29500" data-attr="drop" data-order="3" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/736x/f0/ab/4b/f0ab4b5ea0afd09284b83997f83921cc.jpg" alt="Pearl & Diamond Drop Earrings">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Pearl &amp; Diamond Drop Earrings</div>
      <div class="p-price"><span class="price-now">₹29,500</span></div>
    </div>

    <div class="pcard" data-price="86000" data-attr="chandelier" data-order="4" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1723802205505-2f88b2227718?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGVhcnJpbmdzfGVufDB8fDB8fHww" alt="Éclat Chandelier Earrings">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Éclat Chandelier Earrings</div>
      <div class="p-price"><span class="price-now">₹86,000</span></div>
    </div>

    <div class="pcard" data-price="4200" data-attr="stud" data-order="5" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1703408569138-1ad5616f637b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Moonstone Stud Earrings">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Moonstone Stud Earrings</div>
      <div class="p-price"><span class="price-now">₹4,200</span><span class="price-was">₹5,500</span><span class="price-off">24% off</span></div>
    </div>

    <div class="pcard" data-price="18900" data-attr="hoop" data-order="6" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1705326453273-1c35d7dad309?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGdvbGQlMjBlYXJyaW5nfGVufDB8fDB8fHww" alt="Diamond-Pavé Hoop Earrings">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Diamond-Pavé Hoop Earrings</div>
      <div class="p-price"><span class="price-now">₹18,900</span><span class="price-was">₹24,000</span><span class="price-off">21% off</span></div>
    </div>

    <div class="pcard" data-price="55000" data-attr="chandelier" data-order="7" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://plus.unsplash.com/premium_photo-1757681487679-26d29ce6d18c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDIwfHx8ZW58MHx8fHx8" alt="Emerald Cascade Chandelier">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Emerald Cascade Chandelier</div>
      <div class="p-price"><span class="price-now">₹55,000</span></div>
    </div>

    <div class="pcard" data-price="14500" data-attr="drop" data-order="8" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1629224316810-9d8805b95e76?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZWFycmluZ3xlbnwwfHwwfHx8MA%3D%3D" alt="Garnet Teardrop Earrings">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Garnet Teardrop Earrings</div>
      <div class="p-price"><span class="price-now">₹14,500</span><span class="price-was">₹18,500</span><span class="price-off">22% off</span></div>
    </div>

    <div class="pcard" data-price="8800" data-attr="hoop" data-order="9" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://i.pinimg.com/1200x/60/71/d2/6071d285e1e4920b71414c31d639e21f.jpg" alt="Twisted Gold Hoop Earrings">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Twisted Gold Hoop Earrings</div>
      <div class="p-price"><span class="price-now">₹8,800</span></div>
    </div>

    <%-- ═══════════════ BRACELETS ═══════════════ --%>
    <% } else if(cat.equals("bracelets")){ %>

    <div class="pcard" data-price="46000" data-attr="tennis" data-order="1" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=400&q=80" alt="Diamond Tennis Bracelet">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Diamond Tennis Bracelet</div>
      <div class="p-price"><span class="price-now">₹46,000</span><span class="price-was">₹58,000</span><span class="price-off">21% off</span></div>
    </div>

    <div class="pcard" data-price="7200" data-attr="bangle" data-order="2" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1690175867343-2af70ea57537?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Z29sZCUyMGJhbmdsZXN8ZW58MHx8MHx8fDA%3D" alt="Classic Gold Bangle">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">22K Gold</div><div class="p-name">Classic Gold Bangle</div>
      <div class="p-price"><span class="price-now">₹7,200</span><span class="price-was">₹9,500</span><span class="price-off">24% off</span></div>
    </div>

    <div class="pcard" data-price="22000" data-attr="charm" data-order="3" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1611107683227-e9060eccd846?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8Z29sZCUyMEJyYWNlbGV0c3xlbnwwfHwwfHx8MA%3D%3D" alt="Golden Charm Bracelet">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Golden Charm Bracelet</div>
      <div class="p-price"><span class="price-now">₹22,000</span></div>
    </div>

    <div class="pcard" data-price="82000" data-attr="cuff" data-order="4" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://media.istockphoto.com/id/92910038/photo/photo-of-a-diamond-tennis-bracelet.webp?a=1&b=1&s=612x612&w=0&k=20&c=xb5Wyrq2ASd4VssxFBp6ivCYXAjYc385HlgIWE1knAI=" alt="Éclat Diamond Cuff">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div><div class="p-name">Éclat Diamond Cuff</div>
      <div class="p-price"><span class="price-now">₹82,000</span></div>
    </div>

    <div class="pcard" data-price="5400" data-attr="bangle" data-order="5" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1573408301185-9146fe634ad0?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Hammered Silver Bangle">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div><div class="p-name">Hammered Silver Bangle</div>
      <div class="p-price"><span class="price-now">₹5,400</span><span class="price-was">₹7,000</span><span class="price-off">23% off</span></div>
    </div>

    <div class="pcard" data-price="34500" data-attr="tennis" data-order="6" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://plus.unsplash.com/premium_photo-1724075323544-64a09f14f80b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fGdvbGQlMjBicmFjZWxldHN8ZW58MHx8MHx8fDA%3D" alt="Ruby & Diamond Tennis Bracelet">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div><div class="p-name">Ruby &amp; Diamond Tennis Bracelet</div>
      <div class="p-price"><span class="price-now">₹34,500</span><span class="price-was">₹42,000</span><span class="price-off">18% off</span></div>
    </div>

    <div class="pcard" data-price="12800" data-attr="charm" data-order="7" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://media.istockphoto.com/id/1401114044/photo/woman-with-jewellery-bracelet-fashion-style.jpg?s=2048x2048&w=is&k=20&c=_C0RNui9_-gr7_pIhOwvjo76Z8fUg06u5Ss5edT66oI=" alt="Floral Charm Station Bracelet">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Floral Charm Station Bracelet</div>
      <div class="p-price"><span class="price-now">₹12,800</span></div>
    </div>

    <div class="pcard" data-price="67000" data-attr="cuff" data-order="8" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1721034909472-390b9325f415?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjR8fHJvc2Vnb2xkJTIwYnJhY2VsZXRzfGVufDB8fDB8fHww" alt="Sculptural Rose Gold Cuff">
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div><div class="p-name">Sculptural Rose Gold Cuff</div>
      <div class="p-price"><span class="price-now">₹67,000</span></div>
    </div>

    <div class="pcard" data-price="9600" data-attr="bangle" data-order="9" onclick="openProduct(this)">
      <div class="pcard-img">
        <img src="https://images.unsplash.com/photo-1723522938816-9c57a8c8ce61?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDIzfHx8ZW58MHx8fHx8" alt="Engraved Gold Bangle">
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div><div class="p-name">Engraved Gold Bangle</div>
      <div class="p-price"><span class="price-now">₹9,600</span><span class="price-was">₹12,000</span><span class="price-off">20% off</span></div>
    </div>

    <% } %>

    <%-- ═══════════════ PRODUCTS ADDED VIA ADMIN PANEL ═══════════════ --%>
    <%
      int dbOrder = 1000; // keeps these after all hardcoded cards in "Recommended" sort
      for(Map<String,String> p : dbProducts){
        dbOrder++;
        double priceVal = Double.parseDouble(p.get("price"));
        double origVal  = Double.parseDouble(p.get("original"));
        String priceFmt = String.format("%,.0f", priceVal);
        String origFmt  = origVal > 0 ? String.format("%,.0f", origVal) : "";
        int pctOff = origVal > 0 ? (int)Math.round((1 - priceVal/origVal) * 100) : 0;
        String img = p.get("image");
        boolean hasImg = img != null && !img.trim().isEmpty();
    %>
    <div class="pcard" data-price="<%= (long)priceVal %>" data-attr="<%= esc(p.get("attr")) %>" data-order="<%= dbOrder %>" onclick="openProduct(this)">
      <div class="pcard-img">
        <% if(hasImg){ %>
          <img src="<%= esc(img) %>" alt="<%= esc(p.get("name")) %>">
        <% } else { %>
          <div class="pcard-img-inner"><i class="<%= catIcon %>"></i></div>
        <% } %>
        <% if(!p.get("badge").isEmpty()){ %>
          <span class="badge <%= "New".equals(p.get("badge")) ? "new-badge" : "" %>"><%= esc(p.get("badge")) %></span>
        <% } %>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="event.stopPropagation();quickAdd(this)">Add to Bag</button>
      </div>
      <div class="p-brand"><%= esc(p.get("brand")) %></div>
      <div class="p-name"><%= esc(p.get("name")) %></div>
      <div class="p-price">
        <span class="price-now">₹<%= priceFmt %></span>
        <% if(origVal > 0){ %>
          <span class="price-was">₹<%= origFmt %></span>
          <span class="price-off"><%= pctOff %>% off</span>
        <% } %>
      </div>
    </div>
    <% } %>

  </div><!-- /productsGrid -->
  <p class="no-results" id="noResults">
    <i class="fas fa-search"></i>
    <%= noResultsMsg %>
  </p>

</div><!-- /wrap -->

<!-- ══ FOOTER ══ -->
<footer class="footer">
  <div class="footer-row">
    <a href="index.jsp" class="footer-logo">LUMIÈRE<em>.</em></a>
    <div class="footer-links">
      <a href="#">About</a>
      <a href="size.jsp">Size Guide</a>
      <a href="#">Returns</a>
      <a href="#">Contact</a>
      <a href="#">Privacy</a>
    </div>
    <div class="footer-copy">© 2026 LUMIÈRE Fine Jewellery</div>
  </div>
</footer>

<div class="toast" id="toastEl"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<!-- ══════════════════════════════════════════════
     PRODUCT DETAIL + SIZE CHART MODAL
══════════════════════════════════════════════ -->
<div class="modal-overlay" id="modalOverlay" onclick="closeModal(event)">
  <div class="modal" id="modalBox">
    <button class="modal-close" onclick="closeModalBtn()">✕</button>
    <div class="modal-body">

      <!-- Product summary row -->
      <div class="modal-product">
        <div class="modal-product-icon" id="mIcon"></div>
        <div class="modal-product-info">
          <div class="modal-product-brand" id="mBrand"></div>
          <div class="modal-product-name"  id="mName"></div>
          <div class="modal-product-price" id="mPrice"></div>
          <div class="modal-actions">
            <button class="modal-add-btn" onclick="addToBag()">Add to Bag</button>
            <button class="modal-wish-btn" id="mWishBtn" onclick="toggleModalWish()">
              <i class="far fa-heart"></i> Wishlist
            </button>
          </div>
        </div>
      </div>

      <!-- ─── SIZE CHART: RINGS ─── -->
      <div id="sizeRings">
        <div class="modal-size-title">Size Guide</div>
        <div class="modal-section-heading">Ring <em>Size Calculator</em></div>
        <div class="modal-calc">
          <div class="calc-row">
            <div class="calc-group">
              <label>Measurement</label>
              <input class="calc-input" type="number" id="rInput" placeholder="e.g. 52" step="0.1" oninput="calcRing()">
            </div>
            <div class="calc-group">
              <label>Type</label>
              <div class="calc-units">
                <button class="calc-unit-btn active" id="rTypeCirc" onclick="setRingType('circ')">Circumference</button>
                <button class="calc-unit-btn"        id="rTypeDiam" onclick="setRingType('diam')">Diameter</button>
              </div>
            </div>
            <div class="calc-group">
              <label>Unit</label>
              <div class="calc-units">
                <button class="calc-unit-btn active" id="rUnitMM" onclick="setRingUnit('mm')">mm</button>
                <button class="calc-unit-btn"        id="rUnitIN" onclick="setRingUnit('in')">inch</button>
              </div>
            </div>
            <div class="calc-result">
              <div class="calc-result-label">Your Indian Size</div>
              <div class="calc-result-value" id="rResult">—</div>
              <div class="calc-result-sub"   id="rResultSub">Enter measurement</div>
            </div>
          </div>
        </div>
        <div class="modal-tip">
          <strong>Tips:</strong> Measure at end of day · Knuckles wider? Size to knuckle ·
          Wide bands (&gt;6 mm) go one size up · Avoid measuring cold fingers.
        </div>
        <div class="modal-table-wrap">
          <table>
            <thead><tr><th>Indian Size</th><th>Circumference (mm)</th><th>Diameter (mm)</th><th>US/Canada</th><th>UK/Australia</th></tr></thead>
            <tbody>
              <tr><td>1</td><td>40.8</td><td>13.0</td><td>1</td><td>B</td></tr>
              <tr><td>2</td><td>42.0</td><td>13.4</td><td>1½</td><td>C</td></tr>
              <tr><td>3</td><td>43.2</td><td>13.8</td><td>2</td><td>D</td></tr>
              <tr><td>4</td><td>44.4</td><td>14.1</td><td>2½</td><td>E</td></tr>
              <tr><td>5</td><td>45.6</td><td>14.5</td><td>3</td><td>F</td></tr>
              <tr><td>6</td><td>46.8</td><td>14.9</td><td>3½</td><td>G</td></tr>
              <tr><td>7</td><td>48.0</td><td>15.3</td><td>4</td><td>H</td></tr>
              <tr class="hl"><td>8</td><td>49.3</td><td>15.7</td><td>4¾</td><td>I</td></tr>
              <tr class="hl"><td>9</td><td>50.6</td><td>16.1</td><td>5¼</td><td>J½</td></tr>
              <tr class="hl"><td>10</td><td>51.9</td><td>16.5</td><td>5¾</td><td>K½</td></tr>
              <tr class="hl"><td>11</td><td>53.1</td><td>16.9</td><td>6¼</td><td>L½</td></tr>
              <tr class="hl"><td>12</td><td>54.4</td><td>17.3</td><td>6¾</td><td>M½</td></tr>
              <tr><td>13</td><td>55.7</td><td>17.7</td><td>7¼</td><td>N½</td></tr>
              <tr><td>14</td><td>57.0</td><td>18.1</td><td>7¾</td><td>O½</td></tr>
              <tr><td>15</td><td>58.3</td><td>18.6</td><td>8¼</td><td>P½</td></tr>
              <tr><td>16</td><td>59.5</td><td>18.9</td><td>8¾</td><td>Q½</td></tr>
              <tr><td>17</td><td>60.8</td><td>19.4</td><td>9¼</td><td>R½</td></tr>
              <tr><td>18</td><td>62.1</td><td>19.8</td><td>9¾</td><td>S½</td></tr>
              <tr><td>19</td><td>63.4</td><td>20.2</td><td>10¼</td><td>T½</td></tr>
              <tr><td>20</td><td>64.6</td><td>20.6</td><td>10¾</td><td>U½</td></tr>
            </tbody>
          </table>
        </div>
        <p style="font-size:11px;color:var(--muted);margin-bottom:16px">★ Highlighted rows (8–12) are the most common Indian women's sizes.</p>
        <a href="size.jsp#rings" class="modal-guide-link">Full Size Guide <i class="fas fa-arrow-right"></i></a>
      </div>

      <!-- ─── SIZE CHART: NECKLACES ─── -->
      <div id="sizeNecklaces" style="display:none">
        <div class="modal-size-title">Size Guide</div>
        <div class="modal-section-heading">Necklace <em>Length Guide</em></div>
        <div class="modal-lengths">
          <div class="modal-len-card sel" onclick="selLen(this)">
            <div class="modal-len-name">Collar</div>
            <div class="modal-len-cm">30 – 35 cm</div>
            <div class="modal-len-desc">Sits at the throat. Bold and statement-making.</div>
          </div>
          <div class="modal-len-card" onclick="selLen(this)">
            <div class="modal-len-name">Choker</div>
            <div class="modal-len-cm">35 – 40 cm</div>
            <div class="modal-len-desc">Base of neck. Great for off-shoulder &amp; V-necks.</div>
          </div>
          <div class="modal-len-card" onclick="selLen(this)">
            <div class="modal-len-name">Princess</div>
            <div class="modal-len-cm">43 – 48 cm</div>
            <div class="modal-len-desc">Most popular length. Falls below the collarbone.</div>
          </div>
          <div class="modal-len-card" onclick="selLen(this)">
            <div class="modal-len-name">Matinee</div>
            <div class="modal-len-cm">50 – 60 cm</div>
            <div class="modal-len-desc">Between bust and navel. Great for pendants.</div>
          </div>
          <div class="modal-len-card" onclick="selLen(this)">
            <div class="modal-len-name">Opera</div>
            <div class="modal-len-cm">70 – 86 cm</div>
            <div class="modal-len-desc">Falls below bust. Wear single or doubled up.</div>
          </div>
          <div class="modal-len-card" onclick="selLen(this)">
            <div class="modal-len-name">Rope</div>
            <div class="modal-len-cm">90 cm+</div>
            <div class="modal-len-desc">Longest style. Wrap, knot, or layer freely.</div>
          </div>
        </div>
        <div class="modal-table-wrap">
          <table>
            <thead><tr><th>Style</th><th>Length (cm)</th><th>Length (inches)</th><th>Sits At</th><th>Best For</th></tr></thead>
            <tbody>
              <tr><td>Collar</td><td>30–35</td><td>12–14"</td><td>Throat</td><td>Crew &amp; high necks</td></tr>
              <tr><td>Choker</td><td>35–40</td><td>14–16"</td><td>Base of neck</td><td>Off-shoulder, V-necks</td></tr>
              <tr class="hl"><td>Princess</td><td>43–48</td><td>17–19"</td><td>Below collarbone</td><td>All necklines</td></tr>
              <tr><td>Matinee</td><td>50–60</td><td>20–24"</td><td>Bust to navel</td><td>Casual &amp; business</td></tr>
              <tr><td>Opera</td><td>70–86</td><td>28–34"</td><td>Below bust</td><td>Evening, layering</td></tr>
              <tr><td>Rope</td><td>90+</td><td>36"+"</td><td>Below waist</td><td>Statement, knotting</td></tr>
            </tbody>
          </table>
        </div>
        <div class="modal-tip">
          <strong>Tip:</strong> For sarees, a Princess or Matinee pendant sits beautifully on the blouse.
          Layer a Choker with Princess length for a modern editorial look.
        </div>
        <a href="size.jsp#necklaces" class="modal-guide-link">Full Size Guide <i class="fas fa-arrow-right"></i></a>
      </div>

      <!-- ─── SIZE CHART: BRACELETS ─── -->
      <div id="sizeBracelets" style="display:none">
        <div class="modal-size-title">Size Guide</div>
        <div class="modal-section-heading">Bracelet <em>Size Calculator</em></div>
        <div class="modal-calc">
          <div class="calc-row">
            <div class="calc-group">
              <label>Wrist size (mm)</label>
              <input class="calc-input" type="number" id="bInput" placeholder="e.g. 155" step="1" oninput="calcBracelet()">
            </div>
            <div class="calc-group">
              <label>Fit preference</label>
              <div class="calc-units">
                <button class="calc-unit-btn active" id="bFitSnug"    onclick="setBFit('snug')">Snug</button>
                <button class="calc-unit-btn"        id="bFitComfort" onclick="setBFit('comfort')">Comfort</button>
                <button class="calc-unit-btn"        id="bFitLoose"   onclick="setBFit('loose')">Loose</button>
              </div>
            </div>
            <div class="calc-result">
              <div class="calc-result-label">Recommended Size</div>
              <div class="calc-result-value" id="bResult">—</div>
              <div class="calc-result-sub"   id="bResultSub">Enter wrist size above</div>
            </div>
          </div>
        </div>
        <div class="modal-tip">
          <strong>Tips:</strong> Bangles should slide over the widest part of the hand ·
          Tennis bracelets should lie flat and move freely ·
          Layering 2–3 bracelets? Go one size up per layer · If between sizes, size up.
        </div>
        <div class="modal-table-wrap">
          <table>
            <thead><tr><th>Size</th><th>Bracelet Length</th><th>Wrist Size (mm)</th><th>Fit Type</th><th>Best For</th></tr></thead>
            <tbody>
              <tr><td>XS</td><td>15.5 cm</td><td>130–145</td><td>Snug–Comfort</td><td>Petite wrists, bangles</td></tr>
              <tr class="hl"><td>S</td><td>16.5 cm</td><td>145–155</td><td>Comfort</td><td>Slim wrists, tennis</td></tr>
              <tr class="hl"><td>M</td><td>17.5 cm</td><td>155–165</td><td>Comfort</td><td>Average women's</td></tr>
              <tr class="hl"><td>L</td><td>18.5 cm</td><td>165–175</td><td>Comfort–Loose</td><td>Large women's / Men's</td></tr>
              <tr><td>XL</td><td>19.5 cm</td><td>175–190</td><td>Comfort</td><td>Men's average</td></tr>
              <tr><td>XXL</td><td>21.0 cm</td><td>190+</td><td>Comfort</td><td>Large wrists</td></tr>
            </tbody>
          </table>
        </div>
        <p style="font-size:11px;color:var(--muted);margin-bottom:16px">★ Highlighted rows (S–L) cover most women's wrist sizes.</p>
        <a href="size.jsp#bracelets" class="modal-guide-link">Full Size Guide <i class="fas fa-arrow-right"></i></a>
      </div>

      <!-- ─── SIZE CHART: EARRINGS ─── -->
      <div id="sizeEarrings" style="display:none">
        <div class="modal-size-title">Size Guide</div>
        <div class="modal-section-heading">Earring <em>Types &amp; Sizes</em></div>
        <div class="modal-earring-grid">
          <div class="modal-earring-card">
            <div class="modal-earring-icon"><i class="fas fa-circle"></i></div>
            <div>
              <div class="modal-earring-type">Studs</div>
              <div class="modal-earring-detail">3–10 mm diameter. Sit flush on earlobe. Ideal for everyday wear and second piercings.</div>
            </div>
          </div>
          <div class="modal-earring-card">
            <div class="modal-earring-icon"><i class="fas fa-adjust"></i></div>
            <div>
              <div class="modal-earring-type">Hoops</div>
              <div class="modal-earring-detail">10–60 mm diameter. Small (10–20 mm) for subtle look; large (40–60 mm) for statement.</div>
            </div>
          </div>
          <div class="modal-earring-card">
            <div class="modal-earring-icon"><i class="fas fa-long-arrow-alt-down"></i></div>
            <div>
              <div class="modal-earring-type">Drop / Dangles</div>
              <div class="modal-earring-detail">20–50 mm drop length. Falls below the earlobe. Choose based on ear-to-shoulder distance.</div>
            </div>
          </div>
          <div class="modal-earring-card">
            <div class="modal-earring-icon"><i class="fas fa-sort-amount-down-alt"></i></div>
            <div>
              <div class="modal-earring-type">Chandelier</div>
              <div class="modal-earring-detail">50–100 mm drop. Elaborate multi-tier. Best for formal occasions and ethnic wear.</div>
            </div>
          </div>
        </div>
        <div class="modal-table-wrap">
          <table>
            <thead><tr><th>Type</th><th>Size Range</th><th>Face Shape</th><th>Occasion</th></tr></thead>
            <tbody>
              <tr><td>Studs — Mini</td><td>3–5 mm</td><td>All</td><td>Everyday, office</td></tr>
              <tr><td>Studs — Standard</td><td>6–8 mm</td><td>All</td><td>Daily, casual</td></tr>
              <tr><td>Studs — Statement</td><td>9–12 mm</td><td>Oval, round</td><td>Evening, events</td></tr>
              <tr class="hl"><td>Hoops — Huggies</td><td>10–16 mm</td><td>All</td><td>Everyday favourite</td></tr>
              <tr class="hl"><td>Hoops — Medium</td><td>20–35 mm</td><td>Oval, heart</td><td>Casual, brunch</td></tr>
              <tr><td>Hoops — Large</td><td>40–60 mm</td><td>Oval, long</td><td>Statement, evening</td></tr>
              <tr><td>Drop — Short</td><td>15–25 mm</td><td>Round, square</td><td>Office, daily</td></tr>
              <tr><td>Drop — Long</td><td>30–50 mm</td><td>Round, heart</td><td>Evening, festive</td></tr>
              <tr><td>Chandelier</td><td>50–100 mm</td><td>Oval, long</td><td>Bridal, gala</td></tr>
            </tbody>
          </table>
        </div>
        <div class="modal-tip">
          <strong>Face shape tips:</strong>
          Oval → all styles · Round → long drops add length · Square → hoops soften angles ·
          Heart → wider drops balance a narrow chin · Long face → studs &amp; medium hoops.
        </div>
        <a href="size.jsp#earrings" class="modal-guide-link">Full Size Guide <i class="fas fa-arrow-right"></i></a>
      </div>

    </div><!-- /modal-body -->
  </div><!-- /modal -->
</div><!-- /modal-overlay -->

<script>
/* ══ NAVBAR SCROLL ══ */
window.addEventListener('scroll',()=>{
  const nb = document.getElementById('navbar');
  if(nb) nb.style.boxShadow = window.scrollY>20 ? '0 2px 20px rgba(24,22,15,.07)' : 'none';
});

/* ══ CART — localStorage ══ */
function getCart(){
  try{ return JSON.parse(localStorage.getItem('lumiere_cart')||'[]'); }
  catch(e){ return []; }
}
function saveCart(cart){ localStorage.setItem('lumiere_cart', JSON.stringify(cart)); }

function addItemToCart(name, price, image){
  const cart = getCart();
  const existing = cart.find(i => i.name === name);
  if(existing){
    existing.qty = (existing.qty||1) + 1;
  } else {
    cart.push({ name, price, image: image||'', qty:1 });
  }
  saveCart(cart);
  if(window.refreshNavBadges) window.refreshNavBadges();
  toast('✦ Added to bag — ' + name);
}

function quickAdd(btn){
  const card  = btn.closest('.pcard');
  const name  = card.querySelector('.p-name').textContent;
  const price = parseInt(card.dataset.price);
  const img   = card.querySelector('.pcard-img img');
  const image = img ? img.src : '';
  addItemToCart(name, price, image);
}

/* ══ WISHLIST — localStorage ══ */
function getWish(){
  try{ return JSON.parse(localStorage.getItem('lumiere_wish')||'[]'); }
  catch(e){ return []; }
}
function saveWish(wish){ localStorage.setItem('lumiere_wish', JSON.stringify(wish)); }

function toggleWish(btn, e){
  e.stopPropagation();
  const card  = btn.closest('.pcard');
  const name  = card.querySelector('.p-name').textContent;
  const price = parseInt(card.dataset.price);
  const img   = card.querySelector('.pcard-img img');
  const image = img ? img.src : '';
  const brand = card.querySelector('.p-brand').textContent;

  let wish = getWish();
  const idx = wish.findIndex(i => i.name === name);

  if(idx > -1){
    wish.splice(idx, 1);
    btn.classList.remove('on');
    btn.querySelector('i').className = 'far fa-heart';
    toast('Removed from Wishlist');
  } else {
    wish.push({ name, price, image, brand });
    btn.classList.add('on');
    btn.querySelector('i').className = 'fas fa-heart';
    toast('✦ Saved to Wishlist');
  }

  saveWish(wish);
  if(window.refreshNavBadges) window.refreshNavBadges();

  // sync modal wish btn if open
  const mName = document.getElementById('mName').textContent;
  if(mName === name && document.getElementById('modalOverlay').classList.contains('open')){
    syncModalWishBtn(name);
  }
}

function syncModalWishBtn(name){
  const btn  = document.getElementById('mWishBtn');
  const wish = getWish();
  const found = wish.some(i => i.name === name);
  btn.classList.toggle('on', found);
  btn.querySelector('i').className = found ? 'fas fa-heart' : 'far fa-heart';
}

function toggleModalWish(){
  const name  = document.getElementById('mName').textContent;
  const price = currentCard ? parseInt(currentCard.dataset.price) : 0;
  const img   = currentCard ? currentCard.querySelector('.pcard-img img') : null;
  const image = img ? img.src : '';
  const brand = currentCard ? currentCard.querySelector('.p-brand').textContent : '';

  let wish = getWish();
  const idx = wish.findIndex(i => i.name === name);

  if(idx > -1){
    wish.splice(idx, 1);
    toast('Removed from Wishlist');
  } else {
    wish.push({ name, price, image, brand });
    toast('✦ Saved to Wishlist');
  }

  saveWish(wish);
  if(window.refreshNavBadges) window.refreshNavBadges();
  syncModalWishBtn(name);

  // sync card heart button
  document.querySelectorAll('.pcard').forEach(card=>{
    if(card.querySelector('.p-name').textContent === name){
      const wb    = card.querySelector('.wish-btn');
      const found = wish.some(i => i.name === name);
      wb.classList.toggle('on', found);
      wb.querySelector('i').className = found ? 'fas fa-heart' : 'far fa-heart';
    }
  });
}

/* ══ SYNC HEARTS ON LOAD ══ */
function syncWishHearts(){
  const wish = getWish();
  document.querySelectorAll('.pcard').forEach(card=>{
    const name  = card.querySelector('.p-name').textContent;
    const found = wish.some(i => i.name === name);
    const wb    = card.querySelector('.wish-btn');
    if(wb){
      wb.classList.toggle('on', found);
      wb.querySelector('i').className = found ? 'fas fa-heart' : 'far fa-heart';
    }
  });
}

/* ══ TOAST ══ */
function toast(msg){
  const t = document.getElementById('toastEl');
  document.getElementById('toastMsg').textContent = msg;
  t.classList.add('on');
  clearTimeout(t._timer);
  t._timer = setTimeout(()=>t.classList.remove('on'), 2800);
}

/* ══ FILTERS ══ */
let priceMin=0, priceMax=999999999, attrSel='all';

function setPrice(btn){
  btn.parentElement.querySelectorAll('.filter-chip').forEach(c=>c.classList.remove('active'));
  btn.classList.add('active');
  priceMin = parseInt(btn.dataset.min);
  priceMax = parseInt(btn.dataset.max);
  applyFilters();
}
function setAttr(btn){
  btn.parentElement.querySelectorAll('.filter-chip').forEach(c=>c.classList.remove('active'));
  btn.classList.add('active');
  attrSel = btn.dataset.attr;
  applyFilters();
}
function applyFilters(){
  let visible = 0;
  document.querySelectorAll('.pcard').forEach(card=>{
    const price = parseInt(card.dataset.price);
    const attr  = card.dataset.attr;
    const show  = price>=priceMin && price<=priceMax && (attrSel==='all'||attr===attrSel);
    card.classList.toggle('hidden',!show);
    if(show) visible++;
  });
  document.getElementById('resultCount').textContent = visible;
  document.getElementById('noResults').style.display = visible===0?'block':'none';
}
function sortProducts(mode){
  const grid  = document.getElementById('productsGrid');
  const cards = Array.from(grid.querySelectorAll('.pcard'));
  if(mode==='default')        cards.sort((a,b)=>parseInt(a.dataset.order)-parseInt(b.dataset.order));
  else if(mode==='price-asc') cards.sort((a,b)=>parseInt(a.dataset.price)-parseInt(b.dataset.price));
  else if(mode==='price-desc')cards.sort((a,b)=>parseInt(b.dataset.price)-parseInt(a.dataset.price));
  cards.forEach(c=>grid.appendChild(c));
}

window.addEventListener('DOMContentLoaded',()=>{
  applyFilters();
  syncWishHearts();
  if(window.refreshNavBadges) window.refreshNavBadges();
});

/* ══ MODAL ══ */
const CAT = '<%= cat %>';
let currentCard = null;

function openProduct(card){
  currentCard = card;

  // Get image from img tag
  const imgEl    = card.querySelector('.pcard-img img');
  const imgSrc   = imgEl ? imgEl.src : '';
  const brand    = card.querySelector('.p-brand').textContent;
  const name     = card.querySelector('.p-name').textContent;
  const priceNow = card.querySelector('.price-now').textContent;
  const priceWas = card.querySelector('.price-was') ? card.querySelector('.price-was').textContent : '';

  // Show image in modal or fallback icon
  const mIcon = document.getElementById('mIcon');
  if(imgSrc){
    mIcon.innerHTML = '<img src="'+imgSrc+'" alt="'+name+'" style="width:100%;height:100%;object-fit:cover;">';
  } else {
    const iconMap = {rings:'fa-ring',necklaces:'fa-gem',earrings:'fa-star',bracelets:'fa-circle-notch'};
    mIcon.innerHTML = '<i class="fas '+(iconMap[CAT]||'fa-gem')+'" style="font-size:40px;color:var(--gold);opacity:.5;"></i>';
  }

  document.getElementById('mBrand').textContent = brand;
  document.getElementById('mName').textContent  = name;
  document.getElementById('mPrice').innerHTML   = priceNow + (priceWas ? ' <span>'+priceWas+'</span>' : '');

  syncModalWishBtn(name);

  ['sizeRings','sizeNecklaces','sizeBracelets','sizeEarrings'].forEach(id=>{
    document.getElementById(id).style.display='none';
  });
  if     (CAT==='rings')     document.getElementById('sizeRings').style.display='block';
  else if(CAT==='necklaces') document.getElementById('sizeNecklaces').style.display='block';
  else if(CAT==='bracelets') document.getElementById('sizeBracelets').style.display='block';
  else if(CAT==='earrings')  document.getElementById('sizeEarrings').style.display='block';

  const ri=document.getElementById('rInput'); if(ri) ri.value='';
  const bi=document.getElementById('bInput'); if(bi) bi.value='';
  rType='circ'; rUnit='mm'; bFit='snug';
  const rR=document.getElementById('rResult'); if(rR) rR.textContent='—';
  const rS=document.getElementById('rResultSub'); if(rS) rS.textContent='Enter measurement';
  const bR=document.getElementById('bResult'); if(bR) bR.textContent='—';
  const bS=document.getElementById('bResultSub'); if(bS) bS.textContent='Enter wrist size above';

  document.getElementById('modalOverlay').classList.add('open');
  document.body.style.overflow='hidden';
  document.getElementById('modalBox').scrollTop=0;
}

function closeModal(e){
  if(e.target===document.getElementById('modalOverlay')) closeModalBtn();
}
function closeModalBtn(){
  document.getElementById('modalOverlay').classList.remove('open');
  document.body.style.overflow='';
}
document.addEventListener('keydown',e=>{ if(e.key==='Escape') closeModalBtn(); });

function addToBag(){
  if(!currentCard) return;
  const name  = currentCard.querySelector('.p-name').textContent;
  const price = parseInt(currentCard.dataset.price);
  const img   = currentCard.querySelector('.pcard-img img');
  const image = img ? img.src : '';
  addItemToCart(name, price, image);
  closeModalBtn();
}

/* ══ RING CALCULATOR ══ */
let rType='circ', rUnit='mm';
function setRingType(t){
  rType=t;
  document.getElementById('rTypeCirc').classList.toggle('active',t==='circ');
  document.getElementById('rTypeDiam').classList.toggle('active',t==='diam');
  calcRing();
}
function setRingUnit(u){
  rUnit=u;
  document.getElementById('rUnitMM').classList.toggle('active',u==='mm');
  document.getElementById('rUnitIN').classList.toggle('active',u==='in');
  calcRing();
}
function calcRing(){
  let val=parseFloat(document.getElementById('rInput').value);
  if(isNaN(val)||val<=0){
    document.getElementById('rResult').textContent='—';
    document.getElementById('rResultSub').textContent='Enter a measurement above';
    return;
  }
  if(rUnit==='in') val=val*25.4;
  let circ=rType==='diam'?val*Math.PI:val;
  let size=Math.round((circ-40.8)/1.2+1);
  size=Math.max(1,Math.min(25,size));
  const d=(circ/Math.PI).toFixed(1);
  document.getElementById('rResult').textContent='Size '+size;
  document.getElementById('rResultSub').textContent='Ø '+d+' mm · Circ '+circ.toFixed(1)+' mm';
}

/* ══ BRACELET CALCULATOR ══ */
let bFit='snug';
const fitEase={snug:5,comfort:13,loose:20};
function setBFit(f){
  bFit=f;
  ['Snug','Comfort','Loose'].forEach(k=>{
    document.getElementById('bFit'+k).classList.toggle('active',k.toLowerCase()===f);
  });
  calcBracelet();
}
function calcBracelet(){
  let wrist=parseFloat(document.getElementById('bInput').value);
  if(isNaN(wrist)||wrist<=0){
    document.getElementById('bResult').textContent='—';
    document.getElementById('bResultSub').textContent='Enter wrist size above';
    return;
  }
  const total=wrist+fitEase[bFit];
  const cm=(total/10).toFixed(1);
  let label=total<155?'XS':total<165?'S':total<175?'M':total<185?'L':total<200?'XL':'XXL';
  document.getElementById('bResult').textContent=label+' — '+cm+' cm';
  document.getElementById('bResultSub').textContent='Wrist '+wrist+' mm + '+fitEase[bFit]+' mm ease';
}

/* ══ NECKLACE LENGTH SELECTOR ══ */
function selLen(card){
  document.querySelectorAll('.modal-len-card').forEach(c=>c.classList.remove('sel'));
  card.classList.add('sel');
}
</script>
</body>
</html>
