<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Shopping Bag — LUMIÈRE Fine Jewellery</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;--stone:#F7F4EF;
  --warm:#EDE8DF;--muted:#8A8278;--border:rgba(168,131,74,0.18);--white:#FFFFFF;--danger:#b33a2e;
}
html{scroll-behavior:smooth;height:100%}
body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);font-size:14px;min-height:100vh;display:flex;flex-direction:column}

/* NAVBAR */
.navbar{position:sticky;top:0;z-index:999;background:var(--stone);border-bottom:1px solid var(--border);box-shadow:0 2px 20px rgba(24,22,15,.05)}
.nav-inner{max-width:1100px;margin:0 auto;display:flex;align-items:center;padding:0 32px;height:72px;gap:32px}
.logo{font-family:'Cormorant Garamond',serif;font-size:28px;font-weight:300;letter-spacing:9px;color:var(--ink);text-decoration:none;text-transform:uppercase;flex-shrink:0}
.logo em{color:var(--gold);font-style:normal}
.nav-links{display:flex;gap:24px;flex:1}
.nav-link{font-size:12px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);text-decoration:none;white-space:nowrap;transition:color .2s}
.nav-link:hover{color:var(--gold)}
.nav-right{display:flex;align-items:center;gap:20px;margin-left:auto}
.nav-icon{color:var(--muted);font-size:18px;cursor:pointer;text-decoration:none;position:relative;transition:color .2s}
.nav-icon:hover,.nav-icon.active{color:var(--gold)}
.icon-badge{position:absolute;top:-6px;right:-7px;background:var(--gold);color:var(--white);font-size:9px;font-weight:600;border-radius:50%;width:16px;height:16px;display:flex;align-items:center;justify-content:center}
.nav-auth{display:flex;align-items:center;gap:14px;margin-left:6px;padding-left:18px;border-left:1px solid var(--border)}
.nav-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none;transition:color .2s}
.nav-auth-link:hover{color:var(--gold)}
.nav-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:9px 20px;text-decoration:none;transition:background .2s}
.nav-auth-btn:hover{background:var(--gold-lt)}

/* MAIN */
.main-content{flex:1;width:100%}
.wrap{max-width:1100px;margin:0 auto;padding:0 32px}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.page-header{padding:14px 0 28px;border-bottom:1px solid var(--border);margin-bottom:36px}
.page-title{font-family:'Cormorant Garamond',serif;font-size:clamp(28px,4vw,42px);font-weight:300;color:var(--ink)}
.page-sub{font-size:12px;color:var(--muted);margin-top:6px}

/* LAYOUT */
.cart-layout{display:grid;grid-template-columns:1fr 360px;gap:32px;padding-bottom:80px;align-items:start}

/* CART ITEMS */
.cart-section-label{font-size:10px;letter-spacing:2.5px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:18px}
.cart-items{border:1px solid var(--border);background:var(--white)}
.cart-item{display:flex;gap:20px;padding:24px;border-bottom:1px solid var(--border);position:relative;transition:background .2s}
.cart-item:last-child{border-bottom:none}
.cart-item:hover{background:var(--stone)}
.cart-item-img{width:90px;height:90px;background:var(--warm);border:1px solid var(--border);display:flex;align-items:center;justify-content:center;font-size:32px;color:var(--gold);flex-shrink:0;overflow:hidden}
.cart-item-img i{opacity:.55}
.cart-item-img img{width:100%;height:100%;object-fit:cover;transition:transform .4s}
.cart-item:hover .cart-item-img img{transform:scale(1.06)}
.cart-item-body{flex:1;min-width:0}
.cart-item-brand{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:4px}
.cart-item-name{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:400;color:var(--ink);margin-bottom:10px;line-height:1.3}
.cart-item-meta{display:flex;align-items:center;gap:20px;flex-wrap:wrap}
.qty-control{display:flex;align-items:center;border:1px solid var(--border)}
.qty-btn{width:32px;height:32px;background:none;border:none;cursor:pointer;font-size:16px;color:var(--ink);display:flex;align-items:center;justify-content:center;transition:all .2s;font-family:inherit}
.qty-btn:hover{background:var(--warm);color:var(--gold)}
.qty-num{min-width:36px;height:32px;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:500;border-left:1px solid var(--border);border-right:1px solid var(--border)}
.cart-item-price{font-size:15px;font-weight:500;color:var(--ink);margin-left:auto}
.cart-item-remove{position:absolute;top:20px;right:20px;background:none;border:none;cursor:pointer;font-size:14px;color:var(--muted);transition:color .2s;padding:4px}
.cart-item-remove:hover{color:var(--danger)}
.move-to-wish{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);background:none;border:none;cursor:pointer;font-family:inherit;transition:color .2s;padding:0;display:flex;align-items:center;gap:5px}
.move-to-wish:hover{color:var(--gold)}

/* EMPTY */
.cart-empty{text-align:center;padding:80px 40px;background:var(--white);border:1px solid var(--border)}
.cart-empty i{font-size:40px;color:var(--border);display:block;margin-bottom:18px}
.cart-empty-title{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:300;color:var(--ink);margin-bottom:10px}
.cart-empty-sub{font-size:13px;color:var(--muted);margin-bottom:28px;line-height:1.7}
.btn-gold{display:inline-block;background:var(--gold);color:var(--white);padding:13px 32px;font-size:11px;letter-spacing:2.5px;text-transform:uppercase;text-decoration:none;font-family:inherit;border:none;cursor:pointer;transition:background .2s}
.btn-gold:hover{background:var(--gold-lt)}
.btn-outline{display:inline-block;background:none;color:var(--ink);border:1px solid var(--border);padding:12px 28px;font-size:11px;letter-spacing:2px;text-transform:uppercase;text-decoration:none;font-family:inherit;cursor:pointer;transition:all .2s}
.btn-outline:hover{border-color:var(--gold);color:var(--gold)}

/* CONTINUE STRIP */
.continue-strip{display:flex;align-items:center;justify-content:space-between;padding:16px 0;margin-top:4px}
.continue-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);text-decoration:none;display:flex;align-items:center;gap:8px;transition:color .2s}
.continue-link:hover{color:var(--gold)}

/* SIDEBAR */
.cart-sidebar{position:sticky;top:92px}
.summary-box{background:var(--white);border:1px solid var(--border);padding:28px;margin-bottom:16px}
.summary-title{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;color:var(--ink);margin-bottom:20px;padding-bottom:14px;border-bottom:1px solid var(--border)}
.summary-row{display:flex;justify-content:space-between;font-size:13px;color:var(--muted);margin-bottom:12px}
.summary-row.total{font-size:15px;font-weight:500;color:var(--ink);padding-top:14px;border-top:1px solid var(--border);margin-top:4px;margin-bottom:0}
.summary-row.total span:last-child{color:var(--gold)}
.checkout-btn{width:100%;background:var(--gold);color:var(--white);border:none;padding:16px;font-size:11px;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s;display:flex;align-items:center;justify-content:center;gap:10px;margin-bottom:10px}
.checkout-btn:hover{background:var(--gold-lt)}
.secure-note{display:flex;align-items:center;justify-content:center;gap:6px;font-size:11px;color:var(--muted);margin-top:14px}

/* TRUST STRIP */
.trust-strip{display:grid;grid-template-columns:repeat(3,1fr);gap:12px}
.trust-item{background:var(--white);border:1px solid var(--border);padding:14px;text-align:center}
.trust-item i{font-size:18px;color:var(--gold);display:block;margin-bottom:6px}
.trust-item-title{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--ink);font-weight:500;margin-bottom:3px}
.trust-item-sub{font-size:10px;color:var(--muted)}

/* FOOTER */
.footer{background:#110e09;color:rgba(247,244,239,.45);padding:28px 32px}
.footer-row{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:16px}
.footer-logo{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;letter-spacing:5px;color:var(--stone);text-decoration:none}
.footer-logo em{color:var(--gold);font-style:normal}
.footer-links{display:flex;gap:18px;flex-wrap:wrap}
.footer-links a{font-size:11px;color:rgba(247,244,239,.4);text-decoration:none}
.footer-links a:hover{color:var(--gold)}
.footer-copy{font-size:11px;color:rgba(247,244,239,.3)}

/* TOAST */
.toast{position:fixed;bottom:22px;right:22px;background:var(--ink);color:var(--stone);padding:11px 18px;border-left:2px solid var(--gold);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s}
.toast.on{transform:translateY(0);opacity:1}
.toast i{color:var(--gold);font-size:13px}

/* PAYMENT MODAL */
.pay-overlay{position:fixed;inset:0;background:rgba(24,22,15,.65);z-index:2000;display:flex;align-items:center;justify-content:center;padding:20px;opacity:0;pointer-events:none;transition:opacity .3s}
.pay-overlay.open{opacity:1;pointer-events:all}
.pay-modal{background:var(--stone);width:100%;max-width:540px;max-height:92vh;overflow-y:auto;transform:translateY(20px);transition:transform .3s}
.pay-overlay.open .pay-modal{transform:translateY(0)}
.pay-header{background:var(--ink);padding:20px 24px;display:flex;align-items:center;justify-content:space-between}
.pay-header-title{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--stone)}
.pay-header-title em{color:var(--gold);font-style:italic}
.pay-close{background:none;border:none;color:rgba(247,244,239,.5);font-size:20px;cursor:pointer;line-height:1}
.pay-close:hover{color:var(--gold)}
.pay-body{padding:28px 24px}
.pay-steps{display:flex;align-items:center;justify-content:center;gap:0;margin-bottom:28px}
.pay-step{display:flex;align-items:center;gap:8px;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted)}
.pay-step.active{color:var(--gold)}
.pay-step.done{color:var(--ink)}
.pay-step-num{width:26px;height:26px;border-radius:50%;border:1px solid currentColor;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;flex-shrink:0}
.pay-step.done .pay-step-num{background:var(--ink);border-color:var(--ink);color:var(--white)}
.pay-step.active .pay-step-num{background:var(--gold);border-color:var(--gold);color:var(--white)}
.pay-step-divider{width:40px;height:1px;background:var(--border);margin:0 8px}
.pay-panel{display:none}
.pay-panel.active{display:block}
.pf-group{margin-bottom:16px}
.pf-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);display:block;margin-bottom:6px}
.pf-input{width:100%;background:var(--white);border:1px solid var(--border);padding:11px 14px;font-size:13px;color:var(--ink);font-family:inherit;outline:none;transition:border-color .2s}
.pf-input:focus{border-color:var(--gold)}
.pf-row{display:grid;grid-template-columns:1fr 1fr;gap:14px}
.pf-row-3{display:grid;grid-template-columns:1fr 1fr 1fr;gap:14px}
.pf-select{width:100%;background:var(--white);border:1px solid var(--border);padding:11px 14px;font-size:13px;color:var(--ink);font-family:inherit;outline:none}
.pay-methods{display:flex;gap:0;margin-bottom:22px;border:1px solid var(--border)}
.pay-method-tab{flex:1;padding:12px;text-align:center;cursor:pointer;font-size:11px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);border-right:1px solid var(--border);transition:all .2s;background:var(--white)}
.pay-method-tab:last-child{border-right:none}
.pay-method-tab.active{background:var(--ink);color:var(--gold)}
.pay-method-tab i{display:block;font-size:18px;margin-bottom:4px}
.card-number-wrap{position:relative}
.card-number-wrap input{padding-right:80px}
.card-type-icons{position:absolute;right:12px;top:50%;transform:translateY(-50%);display:flex;gap:4px;font-size:20px}
.upi-apps{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:16px}
.upi-app{background:var(--white);border:1px solid var(--border);padding:14px 8px;text-align:center;cursor:pointer;transition:all .2s}
.upi-app:hover,.upi-app.selected{border-color:var(--gold);background:var(--warm)}
.upi-app i{font-size:22px;display:block;margin-bottom:4px}
.upi-app span{font-size:10px;letter-spacing:.5px;color:var(--muted)}
.bank-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;margin-bottom:16px}
.bank-item{background:var(--white);border:1px solid var(--border);padding:10px;text-align:center;cursor:pointer;font-size:11px;color:var(--muted);transition:all .2s}
.bank-item:hover,.bank-item.selected{border-color:var(--gold);color:var(--gold)}
.pay-order-summary{background:var(--white);border:1px solid var(--border);padding:18px;margin-bottom:20px}
.pay-order-row{display:flex;justify-content:space-between;font-size:12px;color:var(--muted);margin-bottom:8px}
.pay-order-row.total-row{font-size:14px;font-weight:600;color:var(--ink);border-top:1px solid var(--border);padding-top:10px;margin-top:4px;margin-bottom:0}
.pay-order-row.total-row span:last-child{color:var(--gold)}
.pay-btn{width:100%;background:var(--gold);color:var(--white);border:none;padding:15px;font-size:11px;letter-spacing:2.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s;display:flex;align-items:center;justify-content:center;gap:10px;margin-top:20px}
.pay-btn:hover{background:var(--gold-lt)}
.pay-btn:disabled{opacity:.6;cursor:not-allowed}
.pay-back{background:none;border:1px solid var(--border);color:var(--muted);padding:10px 20px;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:all .2s;margin-top:10px;width:100%}
.pay-back:hover{border-color:var(--gold);color:var(--gold)}
.pay-processing{text-align:center;padding:40px 20px}
.pay-processing-ring{width:60px;height:60px;border:3px solid var(--border);border-top:3px solid var(--gold);border-radius:50%;animation:spin 1s linear infinite;margin:0 auto 20px}
@keyframes spin{to{transform:rotate(360deg)}}
.pay-processing-text{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--ink);margin-bottom:8px}
.pay-processing-sub{font-size:12px;color:var(--muted)}
.pay-success{text-align:center;padding:32px 20px}
.pay-success-icon{width:70px;height:70px;background:rgba(46,125,82,.1);border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 20px;font-size:28px;color:#2e7d52}
.pay-success-title{font-family:'Cormorant Garamond',serif;font-size:26px;font-weight:300;color:var(--ink);margin-bottom:8px}
.pay-success-sub{font-size:12px;color:var(--muted);line-height:1.7;margin-bottom:24px}
.pay-success-order{background:var(--white);border:1px solid var(--border);padding:16px;margin-bottom:20px;text-align:left}
.pay-success-order-id{font-size:11px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);margin-bottom:4px}
.pay-success-order-val{font-family:'Cormorant Garamond',serif;font-size:22px;color:var(--gold)}
.pay-success-items{font-size:11px;color:var(--muted);margin-top:8px;line-height:1.8}
.pay-pdf-btn{width:100%;background:var(--ink);color:var(--white);border:none;padding:13px;font-size:10px;letter-spacing:2px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s;display:flex;align-items:center;justify-content:center;gap:8px;margin-bottom:10px}
.pay-pdf-btn:hover{background:#2a2720}
.pay-continue-btn{width:100%;background:var(--gold);color:var(--white);border:none;padding:13px;font-size:10px;letter-spacing:2px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s;display:flex;align-items:center;justify-content:center;gap:8px}
.pay-continue-btn:hover{background:var(--gold-lt)}

@media(max-width:900px){.cart-layout{grid-template-columns:1fr}.cart-sidebar{position:static}}
@media(max-width:600px){.trust-strip{grid-template-columns:1fr}.wrap{padding:0 16px}.pf-row,.pf-row-3{grid-template-columns:1fr}}
@media(max-width:768px){.nav-links,.nav-auth{display:none}.logo{font-size:19px;letter-spacing:4px}}
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
  <div class="nav-inner">
    <a href="index.jsp" class="logo">LUMIÈRE<em>.</em></a>
    <div class="nav-links">
      <a href="index.jsp" class="nav-link">New In</a>
      <a href="categories.jsp" class="nav-link">Collections</a>
      <a href="product.jsp?cat=rings" class="nav-link">Rings</a>
      <a href="product.jsp?cat=necklaces" class="nav-link">Necklaces</a>
      <a href="product.jsp?cat=bracelets" class="nav-link">Bracelets</a>
      <a href="product.jsp?cat=earrings" class="nav-link">Earrings</a>
    </div>
    <div class="nav-right">
      <a href="#" class="nav-icon" title="Search"><i class="fas fa-search"></i></a>
      <a href="wishlist.jsp" class="nav-icon" title="Wishlist" id="navWishIcon">
        <i class="far fa-heart"></i>
        <span class="icon-badge" id="wishBadge" style="display:none">0</span>
      </a>
      <a href="addtobag.jsp" class="nav-icon active" title="Bag" style="position:relative">
        <i class="fas fa-shopping-bag"></i>
        <span class="icon-badge" id="cartBadge">0</span>
      </a>
      <div class="nav-auth">
        <a href="login.jsp" class="nav-auth-link">Login</a>
        <a href="register.jsp" class="nav-auth-btn">Register</a>
      </div>
    </div>
  </div>
</nav>

<!-- MAIN CONTENT AREA (flex:1 pushes footer down) -->
<div class="main-content">
  <div class="wrap">
    <div class="breadcrumb"><a href="index.jsp">Home</a> / Shopping Bag</div>
    <div class="page-header">
      <h1 class="page-title">Shopping Bag</h1>
      <p class="page-sub" id="cartSubLabel">—</p>
    </div>

    <div class="cart-layout" id="cartLayout">
      <!-- LEFT: ITEMS -->
      <div>
        <div class="cart-section-label">Your Items</div>
        <div id="cartItemsContainer"></div>
        <div class="continue-strip">
          <a href="product.jsp?cat=rings" class="continue-link"><i class="fas fa-arrow-left"></i> Continue Shopping</a>
          <button class="btn-outline" onclick="clearCart()">Clear Bag</button>
        </div>
      </div>

      <!-- RIGHT: ORDER SUMMARY -->
      <div class="cart-sidebar">
        <div class="summary-box">
          <div class="summary-title">Order Summary</div>
          <div class="summary-row"><span>Subtotal (<span id="itemCount">0</span> items)</span><span id="subtotalVal">&#8377;0</span></div>
          <div class="summary-row"><span>Shipping</span><span style="color:#2e7d32">Free</span></div>
          <div class="summary-row"><span>GST (3%)</span><span id="gstVal">&#8377;0</span></div>
          <div class="summary-row total"><span>Total</span><span id="totalVal">&#8377;0</span></div>
        </div>
        <button class="checkout-btn" onclick="openPayment()"><i class="fas fa-lock"></i> Secure Checkout</button>
        <div class="secure-note"><i class="fas fa-shield-alt"></i> SSL encrypted &middot; 100% secure</div>
        <br>
        <div class="trust-strip">
          <div class="trust-item"><i class="fas fa-truck"></i><div class="trust-item-title">Free Shipping</div><div class="trust-item-sub">On all orders</div></div>
          <div class="trust-item"><i class="fas fa-undo"></i><div class="trust-item-title">Easy Returns</div><div class="trust-item-sub">15-day policy</div></div>
          <div class="trust-item"><i class="fas fa-certificate"></i><div class="trust-item-title">Certified</div><div class="trust-item-sub">100% genuine</div></div>
        </div>
      </div>
    </div>
  </div>
</div><!-- end main-content -->

<!-- FOOTER -->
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
    <div class="footer-copy">&copy; 2026 LUMIÈRE Fine Jewellery</div>
  </div>
</footer>

<!-- PAYMENT MODAL -->
<div class="pay-overlay" id="payOverlay">
  <div class="pay-modal">
    <div class="pay-header">
      <div class="pay-header-title">Secure <em>Checkout</em></div>
      <button class="pay-close" onclick="closePayment()">&#10005;</button>
    </div>
    <div class="pay-body">

      <!-- STEPS -->
      <div class="pay-steps" id="paySteps">
        <div class="pay-step active" id="step1"><div class="pay-step-num">1</div><span>Shipping</span></div>
        <div class="pay-step-divider"></div>
        <div class="pay-step" id="step2"><div class="pay-step-num">2</div><span>Payment</span></div>
        <div class="pay-step-divider"></div>
        <div class="pay-step" id="step3"><div class="pay-step-num">3</div><span>Confirm</span></div>
      </div>

      <!-- PANEL 1: SHIPPING -->
      <div class="pay-panel active" id="panel1">
        <div class="pf-row">
          <div class="pf-group">
            <label class="pf-label">First Name *</label>
            <input class="pf-input" type="text" id="shipFirst" placeholder="Priya">
          </div>
          <div class="pf-group">
            <label class="pf-label">Last Name *</label>
            <input class="pf-input" type="text" id="shipLast" placeholder="Sharma">
          </div>
        </div>
        <div class="pf-group">
          <label class="pf-label">Email Address *</label>
          <input class="pf-input" type="email" id="shipEmail" placeholder="priya@email.com">
        </div>
        <div class="pf-group">
          <label class="pf-label">Phone Number *</label>
          <input class="pf-input" type="tel" id="shipPhone" placeholder="+91 98765 43210">
        </div>
        <div class="pf-group">
          <label class="pf-label">Address Line 1 *</label>
          <input class="pf-input" type="text" id="shipAddr1" placeholder="House / Flat No., Street">
        </div>
        <div class="pf-group">
          <label class="pf-label">Address Line 2</label>
          <input class="pf-input" type="text" id="shipAddr2" placeholder="Locality / Area (optional)">
        </div>
        <div class="pf-row-3">
          <div class="pf-group">
            <label class="pf-label">City *</label>
            <input class="pf-input" type="text" id="shipCity" placeholder="Mumbai">
          </div>
          <div class="pf-group">
            <label class="pf-label">State *</label>
            <select class="pf-select" id="shipState">
              <option value="">Select</option>
              <option>Maharashtra</option><option>Gujarat</option><option>Delhi</option>
              <option>Karnataka</option><option>Tamil Nadu</option><option>Rajasthan</option>
              <option>West Bengal</option><option>Uttar Pradesh</option><option>Telangana</option>
              <option>Kerala</option><option>Punjab</option><option>Haryana</option>
            </select>
          </div>
          <div class="pf-group">
            <label class="pf-label">Pincode *</label>
            <input class="pf-input" type="text" id="shipPin" placeholder="400001" maxlength="6">
          </div>
        </div>
        <button class="pay-btn" onclick="goToPayment()"><i class="fas fa-arrow-right"></i> Continue to Payment</button>
      </div>

      <!-- PANEL 2: PAYMENT -->
      <div class="pay-panel" id="panel2">
        <div class="pay-order-summary" id="payOrderSummary"></div>
        <div style="font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:12px">Payment Method</div>
        <div class="pay-methods">
          <div class="pay-method-tab active" id="tabCard" onclick="selectMethod('card')">
            <i class="fas fa-credit-card"></i>Card
          </div>
          <div class="pay-method-tab" id="tabUpi" onclick="selectMethod('upi')">
            <i class="fas fa-mobile-alt"></i>UPI
          </div>
          <div class="pay-method-tab" id="tabNet" onclick="selectMethod('net')">
            <i class="fas fa-university"></i>Net Banking
          </div>
          <div class="pay-method-tab" id="tabCod" onclick="selectMethod('cod')">
            <i class="fas fa-money-bill-wave"></i>COD
          </div>
        </div>

        <!-- Card -->
        <div id="methodCard">
          <div class="pf-group">
            <label class="pf-label">Card Number</label>
            <div class="card-number-wrap">
              <input class="pf-input" type="text" id="cardNum" placeholder="4111 1111 1111 1111" maxlength="19" oninput="formatCard(this)">
              <div class="card-type-icons" id="cardTypeIcons">
                <i class="fab fa-cc-visa" style="color:#1a1f71;opacity:.3" id="iconVisa"></i>
                <i class="fab fa-cc-mastercard" style="color:#eb001b;opacity:.3" id="iconMC"></i>
              </div>
            </div>
          </div>
          <div class="pf-group">
            <label class="pf-label">Cardholder Name</label>
            <input class="pf-input" type="text" id="cardName" placeholder="PRIYA SHARMA">
          </div>
          <div class="pf-row">
            <div class="pf-group">
              <label class="pf-label">Expiry (MM/YY)</label>
              <input class="pf-input" type="text" id="cardExp" placeholder="09/28" maxlength="5" oninput="formatExpiry(this)">
            </div>
            <div class="pf-group">
              <label class="pf-label">CVV</label>
              <input class="pf-input" type="password" id="cardCvv" placeholder="•••" maxlength="4">
            </div>
          </div>
          <div style="font-size:11px;color:var(--muted);display:flex;align-items:center;gap:6px;margin-top:4px">
            <i class="fas fa-lock"></i> Your card details are encrypted and secure
          </div>
        </div>

        <!-- UPI -->
        <div id="methodUpi" style="display:none">
          <div class="upi-apps">
            <div class="upi-app" onclick="selectUpi(this,'GPay')">
              <i class="fab fa-google-pay" style="color:#4285f4"></i><span>GPay</span>
            </div>
            <div class="upi-app" onclick="selectUpi(this,'PhonePe')">
              <i class="fas fa-mobile-alt" style="color:#5f259f"></i><span>PhonePe</span>
            </div>
            <div class="upi-app" onclick="selectUpi(this,'Paytm')">
              <i class="fas fa-wallet" style="color:#00baf2"></i><span>Paytm</span>
            </div>
            <div class="upi-app" onclick="selectUpi(this,'BHIM')">
              <i class="fas fa-rupee-sign" style="color:#e67e22"></i><span>BHIM</span>
            </div>
          </div>
          <div class="pf-group">
            <label class="pf-label">Or Enter UPI ID</label>
            <input class="pf-input" type="text" id="upiId" placeholder="yourname@upi">
          </div>
        </div>

        <!-- Net Banking -->
        <div id="methodNet" style="display:none">
          <div class="bank-grid">
            <div class="bank-item" onclick="selectBank(this,'SBI')"><i class="fas fa-university"></i><br>SBI</div>
            <div class="bank-item" onclick="selectBank(this,'HDFC')"><i class="fas fa-university"></i><br>HDFC</div>
            <div class="bank-item" onclick="selectBank(this,'ICICI')"><i class="fas fa-university"></i><br>ICICI</div>
            <div class="bank-item" onclick="selectBank(this,'Axis')"><i class="fas fa-university"></i><br>Axis</div>
            <div class="bank-item" onclick="selectBank(this,'Kotak')"><i class="fas fa-university"></i><br>Kotak</div>
            <div class="bank-item" onclick="selectBank(this,'PNB')"><i class="fas fa-university"></i><br>PNB</div>
          </div>
        </div>

        <!-- COD -->
        <div id="methodCod" style="display:none">
          <div style="background:var(--white);border:1px solid var(--border);padding:18px;text-align:center">
            <i class="fas fa-money-bill-wave" style="font-size:28px;color:var(--gold);display:block;margin-bottom:10px"></i>
            <div style="font-size:13px;color:var(--ink);font-weight:500;margin-bottom:6px">Cash on Delivery</div>
            <div style="font-size:12px;color:var(--muted);line-height:1.7">Pay when your order arrives.<br>Available across India. No extra charges.</div>
          </div>
        </div>

        <button class="pay-btn" onclick="processPayment()" id="payNowBtn"><i class="fas fa-lock"></i> Pay Now</button>
        <button class="pay-back" onclick="goBack(1)"><i class="fas fa-arrow-left"></i> Back to Shipping</button>
      </div>

      <!-- PANEL 3: PROCESSING -->
      <div class="pay-panel" id="panel3">
        <div class="pay-processing" id="processingView">
          <div class="pay-processing-ring"></div>
          <div class="pay-processing-text">Processing your payment…</div>
          <div class="pay-processing-sub" id="processingMsg">Connecting to payment gateway</div>
        </div>
      </div>

      <!-- PANEL 4: SUCCESS -->
      <div class="pay-panel" id="panel4">
        <div class="pay-success">
          <div class="pay-success-icon"><i class="fas fa-check"></i></div>
          <div class="pay-success-title">Order Confirmed!</div>
          <div class="pay-success-sub">Thank you for shopping with LUMIÈRE.<br>Your order has been placed successfully.</div>
          <div class="pay-success-order">
            <div class="pay-success-order-id">Order ID</div>
            <div class="pay-success-order-val" id="successOrderId">LUM-000000</div>
            <div class="pay-success-items" id="successItems"></div>
          </div>
          <button class="pay-pdf-btn" onclick="downloadReceipt()">
            <i class="fas fa-file-pdf"></i> Download Payment Receipt (PDF)
          </button>
          <button class="pay-continue-btn" onclick="finishOrder()">
            <i class="fas fa-shopping-bag"></i> Continue Shopping
          </button>
        </div>
      </div>

    </div>
  </div>
</div>

<div class="toast" id="toastEl"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<script>
function getCart(){ try{ return JSON.parse(localStorage.getItem('lumiere_cart')||'[]'); }catch(e){return[];} }
function saveCart(c){ localStorage.setItem('lumiere_cart', JSON.stringify(c)); }
function getWish(){ try{ return JSON.parse(localStorage.getItem('lumiere_wish')||'[]'); }catch(e){return[];} }
function saveWish(w){ localStorage.setItem('lumiere_wish', JSON.stringify(w)); }
function fmtPrice(n){ return '\u20B9' + n.toLocaleString('en-IN'); }

function toast(msg){
  var t=document.getElementById('toastEl');
  document.getElementById('toastMsg').textContent=msg;
  t.classList.add('on');
  clearTimeout(t._t);
  t._t=setTimeout(function(){ t.classList.remove('on'); },2800);
}

function updateBadges(){
  var cart=getCart(), wish=getWish();
  var cartTotal=cart.reduce(function(s,i){return s+i.qty;},0);
  document.getElementById('cartBadge').textContent=cartTotal;
  var wb=document.getElementById('wishBadge');
  if(wish.length>0){wb.style.display='flex';wb.textContent=wish.length;}
  else wb.style.display='none';
}

function renderCart(){
  var cart=getCart();
  var container=document.getElementById('cartItemsContainer');
  var subtotal=cart.reduce(function(s,i){return s+i.price*i.qty;},0);
  var gst=Math.round(subtotal*0.03);
  var total=subtotal+gst;
  var totalItems=cart.reduce(function(s,i){return s+i.qty;},0);

  document.getElementById('itemCount').textContent=totalItems;
  document.getElementById('subtotalVal').textContent=fmtPrice(subtotal);
  document.getElementById('gstVal').textContent=fmtPrice(gst);
  document.getElementById('totalVal').textContent=fmtPrice(total);
  document.getElementById('cartSubLabel').textContent=totalItems+' item'+(totalItems!==1?'s':'')+' in your bag';

  if(cart.length===0){
    container.innerHTML=
      '<div class="cart-empty">'+
        '<i class="fas fa-shopping-bag"></i>'+
        '<div class="cart-empty-title">Your bag is empty</div>'+
        '<div class="cart-empty-sub">Discover our curated collections and add pieces you love.</div>'+
        '<a href="product.jsp?cat=rings" class="btn-gold">Explore Collections</a>'+
      '</div>';
    return;
  }

  var html='<div class="cart-items">';
  cart.forEach(function(item,idx){
    html+=
      '<div class="cart-item">'+
        '<div class="cart-item-img">'+
          (item.image?'<img src="'+item.image+'" alt="'+item.name+'">':'<i class="fas fa-gem"></i>')+
        '</div>'+
        '<div class="cart-item-body">'+
          '<div class="cart-item-brand">'+(item.brand||'')+'</div>'+
          '<div class="cart-item-name">'+item.name+'</div>'+
          '<div class="cart-item-meta">'+
            '<div class="qty-control">'+
              '<button class="qty-btn" onclick="changeQty('+idx+',-1)">\u2212</button>'+
              '<span class="qty-num">'+item.qty+'</span>'+
              '<button class="qty-btn" onclick="changeQty('+idx+',1)">+</button>'+
            '</div>'+
            '<button class="move-to-wish" onclick="moveToWish('+idx+')"><i class="far fa-heart"></i> Save for later</button>'+
            '<span class="cart-item-price">'+fmtPrice(item.price*item.qty)+'</span>'+
          '</div>'+
        '</div>'+
        '<button class="cart-item-remove" onclick="removeItem('+idx+')" title="Remove"><i class="fas fa-times"></i></button>'+
      '</div>';
  });
  html+='</div>';
  container.innerHTML=html;
}

function changeQty(idx,delta){
  var cart=getCart();
  cart[idx].qty+=delta;
  if(cart[idx].qty<=0) cart.splice(idx,1);
  saveCart(cart);renderCart();updateBadges();
}
function removeItem(idx){
  var cart=getCart();
  var name=cart[idx].name;
  cart.splice(idx,1);
  saveCart(cart);renderCart();updateBadges();
  toast('Removed \u2014 '+name);
}
function moveToWish(idx){
  var cart=getCart();var item=cart[idx];var wish=getWish();
  if(!wish.find(function(w){return w.name===item.name;})){
    wish.push({name:item.name,brand:item.brand,price:item.price,icon:item.icon});
    saveWish(wish);
  }
  cart.splice(idx,1);saveCart(cart);renderCart();updateBadges();
  toast('\u2746 Saved to Wishlist \u2014 '+item.name);
}
function clearCart(){
  if(!confirm('Clear your entire bag?'))return;
  saveCart([]);renderCart();updateBadges();
}

/* ── PAYMENT FLOW ── */
var currentMethod='card';
var selectedUpiApp='';
var selectedBank='';
var orderData=null;

function openPayment(){
  var cart=getCart();
  if(cart.length===0){toast('Your bag is empty!');return;}
  document.getElementById('payOverlay').classList.add('open');
  document.body.style.overflow='hidden';
  showPayPanel(1);
}
function closePayment(){
  document.getElementById('payOverlay').classList.remove('open');
  document.body.style.overflow='';
}

function showPayPanel(n){
  [1,2,3,4].forEach(function(i){
    document.getElementById('panel'+i).classList.remove('active');
  });
  document.getElementById('panel'+n).classList.add('active');
  if(n<=3){
    [1,2,3].forEach(function(i){
      var el=document.getElementById('step'+i);
      el.classList.remove('active','done');
      if(i<n) el.classList.add('done');
      else if(i===n) el.classList.add('active');
    });
  }
  if(n===2) buildOrderSummary();
}

function goToPayment(){
  var first=document.getElementById('shipFirst').value.trim();
  var last=document.getElementById('shipLast').value.trim();
  var email=document.getElementById('shipEmail').value.trim();
  var phone=document.getElementById('shipPhone').value.trim();
  var addr1=document.getElementById('shipAddr1').value.trim();
  var city=document.getElementById('shipCity').value.trim();
  var state=document.getElementById('shipState').value;
  var pin=document.getElementById('shipPin').value.trim();
  if(!first||!last||!email||!phone||!addr1||!city||!state||!pin){
    toast('Please fill all required fields');return;
  }
  if(!/^\d{6}$/.test(pin)){toast('Enter a valid 6-digit pincode');return;}
  showPayPanel(2);
}

function goBack(panel){ showPayPanel(panel); }

function buildOrderSummary(){
  var cart=getCart();
  var subtotal=cart.reduce(function(s,i){return s+i.price*i.qty;},0);
  var gst=Math.round(subtotal*0.03);
  var total=subtotal+gst;
  var rows=cart.map(function(i){
    return '<div class="pay-order-row"><span>'+i.name+' \xd7'+i.qty+'</span><span>'+fmtPrice(i.price*i.qty)+'</span></div>';
  }).join('');
  rows+='<div class="pay-order-row"><span>GST (3%)</span><span>'+fmtPrice(gst)+'</span></div>';
  rows+='<div class="pay-order-row"><span>Shipping</span><span style="color:#2e7d32">Free</span></div>';
  rows+='<div class="pay-order-row total-row"><span>Total</span><span>'+fmtPrice(total)+'</span></div>';
  document.getElementById('payOrderSummary').innerHTML=rows;
}

function selectMethod(m){
  currentMethod=m;
  ['card','upi','net','cod'].forEach(function(x){
    var cap=x.charAt(0).toUpperCase()+x.slice(1);
    document.getElementById('tab'+cap).classList.remove('active');
    document.getElementById('method'+cap).style.display='none';
  });
  var capM=m.charAt(0).toUpperCase()+m.slice(1);
  document.getElementById('tab'+capM).classList.add('active');
  document.getElementById('method'+capM).style.display='block';
  var labels={card:'Pay Now',upi:'Pay via UPI',net:'Pay via Net Banking',cod:'Place Order (COD)'};
  document.getElementById('payNowBtn').innerHTML='<i class="fas fa-lock"></i> '+labels[m];
}

function formatCard(input){
  var v=input.value.replace(/\D/g,'').substring(0,16);
  input.value=v.replace(/(.{4})/g,'$1 ').trim();
  document.getElementById('iconVisa').style.opacity=v.startsWith('4')?'1':'.3';
  document.getElementById('iconMC').style.opacity=(v.startsWith('5')||v.startsWith('2'))?'1':'.3';
}
function formatExpiry(input){
  var v=input.value.replace(/\D/g,'');
  if(v.length>=2) v=v.substring(0,2)+'/'+v.substring(2,4);
  input.value=v;
}
function selectUpi(el,app){
  document.querySelectorAll('.upi-app').forEach(function(a){a.classList.remove('selected');});
  el.classList.add('selected');
  selectedUpiApp=app;
}
function selectBank(el,bank){
  document.querySelectorAll('.bank-item').forEach(function(b){b.classList.remove('selected');});
  el.classList.add('selected');
  selectedBank=bank;
}

function processPayment(){
  var cart=getCart();
  var subtotal=cart.reduce(function(s,i){return s+i.price*i.qty;},0);
  var gst=Math.round(subtotal*0.03);
  var total=subtotal+gst;

  var form=document.createElement('form');
  form.method='POST';
  form.action='PaymentServlet';
  var fields={
    shipFirst:document.getElementById('shipFirst').value,
    shipLast:document.getElementById('shipLast').value,
    shipEmail:document.getElementById('shipEmail').value,
    shipPhone:document.getElementById('shipPhone').value,
    shipAddr1:document.getElementById('shipAddr1').value,
    shipAddr2:document.getElementById('shipAddr2').value,
    shipCity:document.getElementById('shipCity').value,
    shipState:document.getElementById('shipState').value,
    shipPin:document.getElementById('shipPin').value,
    paymentMethod:currentMethod,
    cardNum:document.getElementById('cardNum')?document.getElementById('cardNum').value:'',
    upiId:document.getElementById('upiId')?document.getElementById('upiId').value:'',
    bankName:selectedBank,
    orderSubtotal:subtotal,
    orderGst:gst,
    orderTotal:total,
    itemsJson:JSON.stringify(cart)
  };
  Object.keys(fields).forEach(function(key){
    var input=document.createElement('input');
    input.type='hidden';input.name=key;input.value=fields[key];
    form.appendChild(input);
  });

  showPayPanel(3);
  simulateProcessing();
  // To submit to servlet, uncomment:
  // document.body.appendChild(form); form.submit();
}

function simulateProcessing(){
  var msgs=['Connecting to payment gateway\u2026','Verifying payment details\u2026','Authenticating transaction\u2026','Confirming with bank\u2026','Finalising your order\u2026'];
  var i=0;
  var msgEl=document.getElementById('processingMsg');
  var interval=setInterval(function(){
    if(i<msgs.length){ msgEl.textContent=msgs[i]; i++; }
    else { clearInterval(interval); completeOrder(); }
  },700);
}

function completeOrder(){
  var cart=getCart();
  var subtotal=cart.reduce(function(s,i){return s+i.price*i.qty;},0);
  var gst=Math.round(subtotal*0.03);
  var total=subtotal+gst;
  var orderId='LUM-'+Math.floor(100000+Math.random()*900000);
  var now=new Date();

  orderData={
    orderId:orderId,
    date:now.toLocaleDateString('en-IN',{day:'2-digit',month:'long',year:'numeric'}),
    time:now.toLocaleTimeString('en-IN',{hour:'2-digit',minute:'2-digit'}),
    name:document.getElementById('shipFirst').value+' '+document.getElementById('shipLast').value,
    email:document.getElementById('shipEmail').value,
    phone:document.getElementById('shipPhone').value,
    address:document.getElementById('shipAddr1').value+
      (document.getElementById('shipAddr2').value?', '+document.getElementById('shipAddr2').value:'')+
      ', '+document.getElementById('shipCity').value+
      ', '+document.getElementById('shipState').value+
      ' - '+document.getElementById('shipPin').value,
    method:currentMethod==='card'?'Credit / Debit Card':
           currentMethod==='upi'?'UPI ('+(selectedUpiApp||document.getElementById('upiId').value)+')':
           currentMethod==='net'?'Net Banking ('+selectedBank+')':'Cash on Delivery',
    items:cart,subtotal:subtotal,gst:gst,total:total
  };

  document.getElementById('successOrderId').textContent=orderId;
  var itemList=cart.map(function(i){return '\u2022 '+i.name+' \xd7'+i.qty+' \u2014 '+fmtPrice(i.price*i.qty);}).join('\n');
  document.getElementById('successItems').textContent=itemList;
  showPayPanel(4);
  document.getElementById('paySteps').style.display='none';
  saveCart([]);
  updateBadges();
}

function finishOrder(){
  closePayment();
  renderCart();
  document.getElementById('paySteps').style.display='flex';
  orderData=null;
}

function downloadReceipt(){
  if(!orderData){toast('No order data available');return;}
  var jsPDF=window.jspdf.jsPDF;
  var doc=new jsPDF({orientation:'portrait',unit:'mm',format:'a4'});
  var W=210,margin=20,y=20;

  doc.setFillColor(24,22,15);doc.rect(0,0,W,40,'F');
  doc.setTextColor(247,244,239);doc.setFont('helvetica','bold');doc.setFontSize(22);doc.text('LUMIERE.',margin,26);
  doc.setFontSize(8);doc.setFont('helvetica','normal');doc.setTextColor(168,131,74);doc.text('FINE JEWELLERY',margin,33);
  doc.setTextColor(247,244,239);doc.setFontSize(11);doc.setFont('helvetica','bold');doc.text('PAYMENT RECEIPT',W-margin,22,{align:'right'});
  doc.setFontSize(8);doc.setFont('helvetica','normal');doc.setTextColor(168,131,74);doc.text(orderData.date+' at '+orderData.time,W-margin,30,{align:'right'});

  y=52;doc.setDrawColor(168,131,74);doc.setLineWidth(0.5);doc.line(margin,y,W-margin,y);y+=8;
  doc.setFont('helvetica','bold');doc.setFontSize(13);doc.setTextColor(24,22,15);doc.text('Order '+orderData.orderId,margin,y);
  doc.setFillColor(46,125,82);doc.roundedRect(W-margin-28,y-6,28,8,2,2,'F');
  doc.setTextColor(255,255,255);doc.setFontSize(7);doc.text('CONFIRMED',W-margin-14,y-1,{align:'center'});y+=12;

  var col1=margin,col2=W/2+5;
  doc.setFillColor(247,244,239);doc.rect(margin,y,W-2*margin,32,'F');
  doc.setTextColor(138,130,120);doc.setFontSize(7);doc.setFont('helvetica','bold');
  doc.text('CUSTOMER DETAILS',col1+4,y+6);doc.text('SHIPPING ADDRESS',col2,y+6);
  doc.setFont('helvetica','normal');doc.setTextColor(24,22,15);doc.setFontSize(9);doc.text(orderData.name,col1+4,y+13);
  doc.setFontSize(8);doc.setTextColor(80,80,80);doc.text(orderData.email,col1+4,y+19);doc.text(orderData.phone,col1+4,y+25);
  doc.setFontSize(8);doc.setTextColor(24,22,15);
  var addrLines=doc.splitTextToSize(orderData.address,80);doc.text(addrLines,col2,y+13);y+=38;

  doc.setFillColor(237,232,223);doc.rect(margin,y,W-2*margin,10,'F');
  doc.setTextColor(138,130,120);doc.setFontSize(7);doc.setFont('helvetica','bold');
  doc.text('PAYMENT METHOD',col1+4,y+4);doc.text('TRANSACTION ID',col2,y+4);
  doc.setFont('helvetica','normal');doc.setTextColor(24,22,15);doc.setFontSize(8);
  doc.text(orderData.method,col1+4,y+8.5);doc.text('TXN'+Math.floor(1e10+Math.random()*9e10),col2,y+8.5);y+=16;

  doc.setFillColor(24,22,15);doc.rect(margin,y,W-2*margin,8,'F');
  doc.setTextColor(255,255,255);doc.setFontSize(7);doc.setFont('helvetica','bold');
  doc.text('ITEM',col1+4,y+5.5);doc.text('QTY',W-70,y+5.5,{align:'center'});
  doc.text('UNIT PRICE',W-50,y+5.5,{align:'right'});doc.text('AMOUNT',W-margin,y+5.5,{align:'right'});y+=8;

  orderData.items.forEach(function(item,idx){
    var bg=idx%2===0?[255,255,255]:[247,244,239];
    doc.setFillColor(bg[0],bg[1],bg[2]);doc.rect(margin,y,W-2*margin,9,'F');
    doc.setTextColor(24,22,15);doc.setFont('helvetica','normal');doc.setFontSize(8);
    var iname=doc.splitTextToSize(item.name,90);doc.text(iname[0],col1+4,y+6);
    doc.setTextColor(138,130,120);doc.text('x'+item.qty,W-70,y+6,{align:'center'});
    doc.setTextColor(24,22,15);doc.text('\u20B9'+item.price.toLocaleString('en-IN'),W-50,y+6,{align:'right'});
    doc.setFont('helvetica','bold');doc.text('\u20B9'+(item.price*item.qty).toLocaleString('en-IN'),W-margin,y+6,{align:'right'});
    y+=9;
  });

  y+=4;doc.setDrawColor(237,232,223);doc.setLineWidth(0.3);doc.line(W-80,y,W-margin,y);y+=5;
  function totRow(label,val,bold,gold){
    doc.setFont('helvetica',bold?'bold':'normal');doc.setFontSize(bold?10:8);
    if(gold){doc.setTextColor(168,131,74);}else{doc.setTextColor(bold?24:80,bold?22:80,bold?15:80);}
    doc.text(label,W-80,y);doc.text(val,W-margin,y,{align:'right'});y+=bold?7:5;
  }
  totRow('Subtotal','\u20B9'+orderData.subtotal.toLocaleString('en-IN'),false,false);
  totRow('GST (3%)','\u20B9'+orderData.gst.toLocaleString('en-IN'),false,false);
  totRow('Shipping','FREE',false,false);
  doc.setDrawColor(168,131,74);doc.line(W-80,y,W-margin,y);y+=4;
  doc.setFont('helvetica','bold');doc.setFontSize(11);doc.setTextColor(24,22,15);doc.text('TOTAL PAID',W-80,y);
  doc.setTextColor(168,131,74);doc.text('\u20B9'+orderData.total.toLocaleString('en-IN'),W-margin,y,{align:'right'});y+=14;

  doc.setFillColor(24,22,15);doc.rect(0,y,W,30,'F');
  doc.setTextColor(168,131,74);doc.setFontSize(9);doc.setFont('helvetica','bold');
  doc.text('LUMIERE. Fine Jewellery',W/2,y+8,{align:'center'});
  doc.setTextColor(138,130,120);doc.setFontSize(7);doc.setFont('helvetica','normal');
  doc.text('Thank you for your purchase. For queries: support@lumiere.in | lumiere.in',W/2,y+15,{align:'center'});
  doc.text('This is a computer-generated receipt. No signature required.',W/2,y+21,{align:'center'});
  doc.save('LUMIERE-Receipt-'+orderData.orderId+'.pdf');
  toast('Receipt downloaded!');
}

window.addEventListener('DOMContentLoaded',function(){
  if(window.location.search.indexOf('success=1')!==-1){
    saveCart([]);updateBadges();
  }
  renderCart();
  updateBadges();
});
</script>
</body>
</html>
