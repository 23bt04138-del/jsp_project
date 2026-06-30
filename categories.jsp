<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<%
  request.setAttribute("activePage", "categories");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Collections &#8212; LUMIERE Fine Jewellery</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;
  --stone:#F7F4EF;--warm:#EDE8DF;--muted:#8A8278;
  --border:rgba(168,131,74,0.18);--white:#FFFFFF;
}
html{scroll-behavior:smooth}
body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);overflow-x:hidden;font-size:14px}

/* NAVBAR */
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
.nav-icon{color:var(--muted);font-size:18px;cursor:pointer;text-decoration:none;position:relative;display:inline-flex;align-items:center;justify-content:center;z-index:2;transition:color .2s}
.nav-icon:hover{color:var(--gold)}
.icon-badge{position:absolute;top:-6px;right:-7px;background:var(--gold);color:#fff;font-size:9px;font-weight:600;border-radius:50%;width:16px;height:16px;display:none;align-items:center;justify-content:center;pointer-events:none;z-index:1}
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
.drawer-link.active,.drawer-link:hover{color:var(--gold)}
.drawer-auth{display:flex;gap:16px;padding-top:20px;align-items:center}
.drawer-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none}
.drawer-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:9px 18px;text-decoration:none}

/* PAGE HERO */
.page-hero{background:var(--warm);border-bottom:1px solid var(--border);text-align:center;padding:60px 32px 52px}
.hero-eyebrow{font-size:10px;letter-spacing:4px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:14px}
.hero-title{font-family:'Cormorant Garamond',serif;font-size:clamp(34px,5vw,54px);font-weight:300;line-height:1.1;color:var(--ink);margin-bottom:14px}
.hero-title em{font-style:italic;color:var(--gold)}
.hero-line{width:44px;height:1px;background:var(--gold);margin:0 auto 18px}
.hero-sub{font-size:13px;color:var(--muted);line-height:1.8;max-width:420px;margin:0 auto}

/* WRAP */
.wrap{max-width:1100px;margin:0 auto;padding:0 32px}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.section{padding:52px 0 64px}
.section-head{margin-bottom:36px}
.eyebrow{font-size:10px;letter-spacing:3.5px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:8px}
.section-title{font-family:'Cormorant Garamond',serif;font-size:clamp(26px,3vw,36px);font-weight:300;color:var(--ink)}
.section-title em{font-style:italic;color:var(--gold)}

/* ── CATEGORY CARDS ── */
.cat-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:20px}

/* Base card: left=text, right=image */
.cat-card{
  position:relative;
  display:flex;
  flex-direction:row;
  background:var(--warm);
  border:1px solid var(--border);
  overflow:hidden;
  cursor:pointer;
  text-decoration:none;
  min-height:220px;
  transition:border-color .3s, box-shadow .3s;
}
.cat-card:hover{border-color:var(--gold-lt);box-shadow:0 6px 32px rgba(24,22,15,.09)}

/* LEFT: text body */
.cat-card-body{
  flex:1;
  display:flex;
  flex-direction:column;
  justify-content:flex-end;
  padding:28px 28px 28px 28px;
  z-index:2;
  position:relative;
}
.cat-label{font-size:10px;letter-spacing:3px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:6px}
.cat-name{font-family:'Cormorant Garamond',serif;font-size:clamp(26px,3vw,36px);font-weight:300;color:var(--ink);margin-bottom:6px}
.cat-count{font-size:11px;color:var(--muted);letter-spacing:.5px;margin-bottom:18px}
.cat-cta{display:inline-flex;align-items:center;gap:8px;font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--ink);font-weight:500;border-bottom:1px solid var(--border);padding-bottom:2px;transition:border-color .2s}
.cat-card:hover .cat-cta{border-color:var(--gold);color:var(--gold)}

/* RIGHT: image panel */
.cat-card-img{
  width:45%;
  flex-shrink:0;
  position:relative;
  overflow:hidden;
  background:var(--warm);
}
.cat-card-img img{
  width:100%;
  height:100%;
  object-fit:cover;
  display:block;
  transition:transform .5s ease;
}
.cat-card:hover .cat-card-img img{transform:scale(1.06)}

/* Placeholder when no image */
.cat-card-img-placeholder{
  width:100%;
  height:100%;
  display:flex;
  align-items:center;
  justify-content:center;
  font-size:80px;
  color:var(--gold);
  opacity:.15;
}

/* FEATURED card — full width, image takes right 40% */
.cat-card.featured{
  grid-column:1/-1;
  min-height:280px;
}
.cat-card.featured .cat-card-body{
  padding:40px 48px;
}
.cat-card.featured .cat-name{font-size:clamp(36px,4vw,52px)}
.cat-card.featured .cat-card-img{width:42%}

/* MINI ROW */
.mini-row{display:grid;grid-template-columns:repeat(3,1fr);gap:20px;margin-top:20px}
.mini-card{background:var(--white);border:1px solid var(--border);padding:28px 20px;text-align:center;cursor:pointer;text-decoration:none;transition:border-color .25s;position:relative;overflow:hidden}
.mini-card::after{content:'';position:absolute;bottom:0;left:0;right:0;height:2px;background:var(--gold);transform:scaleX(0);transition:transform .3s}
.mini-card:hover{border-color:var(--gold-lt)}.mini-card:hover::after{transform:scaleX(1)}
.mini-icon{font-size:28px;color:var(--gold);margin-bottom:12px;opacity:.7}
.mini-name{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:400;color:var(--ink);margin-bottom:4px}
.mini-desc{font-size:11px;color:var(--muted);line-height:1.6}

/* TRUST STRIP */
.trust-strip{background:var(--ink);padding:28px 32px}
.trust-inner{max-width:1100px;margin:0 auto;display:flex;justify-content:center;gap:56px;flex-wrap:wrap}
.trust-item{display:flex;align-items:center;gap:10px;font-size:11px;letter-spacing:.5px;color:rgba(247,244,239,.55)}
.trust-item i{color:var(--gold);font-size:16px}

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

/* RESPONSIVE */
@media(max-width:1024px){.cat-grid{grid-template-columns:1fr 1fr}}
@media(max-width:768px){
  .nav-links,.nav-right .nav-icon,.nav-auth{display:none!important}
  .nav-hamburger{display:flex}
  .logo{font-size:19px;letter-spacing:4px}
  .wrap{padding:0 16px}
  .cat-grid{grid-template-columns:1fr}
  .cat-card.featured{grid-column:1}
  .cat-card-img{width:38%}
  .cat-card.featured .cat-card-body{padding:24px}
  .mini-row{grid-template-columns:1fr}
  .trust-inner{gap:28px}
  .footer-row{flex-direction:column;text-align:center}
  .page-hero{padding:40px 20px}
}
@media(max-width:480px){
  .cat-card{flex-direction:column}
  .cat-card-img{width:100%;height:180px}
  .cat-card.featured .cat-card-img{width:100%;height:200px}
}
</style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<!-- PAGE HERO -->
<div class="page-hero">
  <div class="hero-eyebrow">Summer Collection 2026</div>
  <h1 class="hero-title">Our <em>Collections</em></h1>
  <div class="hero-line"></div>
  <p class="hero-sub">Every piece handcrafted with purpose &#8212; explore our full range of fine jewellery, from everyday elegance to statement occasions.</p>
</div>

<!-- BREADCRUMB -->
<div class="wrap">
  <div class="breadcrumb"><a href="index.jsp">Home</a> / Collections</div>
</div>

<!-- MAIN CATEGORIES -->
<div class="wrap">
  <div class="section">
    <div class="section-head">
      <div class="eyebrow">Browse by Type</div>
      <h2 class="section-title">Shop by <em>Category</em></h2>
    </div>

    <div class="cat-grid">

      <!-- RINGS — featured full width -->
      <a href="product.jsp?cat=rings" class="cat-card featured">
        <div class="cat-card-body">
          <div class="cat-label">Most Popular</div>
          <div class="cat-name">Rings</div>
          <div class="cat-count">240+ designs &middot; 18K Gold, Platinum, Silver</div>
          <span class="cat-cta">Explore Rings <i class="fas fa-arrow-right"></i></span>
        </div>
        <div class="cat-card-img">
          <!-- REPLACE WITH YOUR IMAGE -->
          <img src="https://images.unsplash.com/photo-1666082972600-eb7397a4f7c7?q=80&w=1063&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Rings Collection">
          <!-- FALLBACK ICON (remove when image added) -->
          <noscript><div class="cat-card-img-placeholder"><i class="fas fa-ring"></i></div></noscript>
        </div>
      </a>

      <!-- NECKLACES -->
      <a href="product.jsp?cat=necklaces" class="cat-card">
        <div class="cat-card-body">
          <div class="cat-label">New Arrivals</div>
          <div class="cat-name">Necklaces</div>
          <div class="cat-count">310+ designs &middot; Pendants, Chains, Chokers</div>
          <span class="cat-cta">Explore Necklaces <i class="fas fa-arrow-right"></i></span>
        </div>
        <div class="cat-card-img">
          <!-- REPLACE WITH YOUR IMAGE -->
          <img src="https://images.unsplash.com/photo-1705326452390-3ecf6070595f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDJ8fG5lY2tsYWNlfGVufDB8fDB8fHww" alt="Necklaces Collection">
        </div>
      </a>

      <!-- EARRINGS -->
      <a href="product.jsp?cat=earrings" class="cat-card">
        <div class="cat-card-body">
          <div class="cat-label">Bestsellers</div>
          <div class="cat-name">Earrings</div>
          <div class="cat-count">420+ designs &middot; Studs, Hoops, Drop, Chandelier</div>
          <span class="cat-cta">Explore Earrings <i class="fas fa-arrow-right"></i></span>
        </div>
        <div class="cat-card-img">
          <!-- REPLACE WITH YOUR IMAGE -->
          <img src="https://images.unsplash.com/photo-1723802205505-2f88b2227718?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGVhcnJpbmdzfGVufDB8fDB8fHww" alt="Earrings Collection">
        </div>
      </a>

      <!-- BRACELETS -->
      <a href="product.jsp?cat=bracelets" class="cat-card">
        <div class="cat-card-body">
          <div class="cat-label">Trending</div>
          <div class="cat-name">Bracelets</div>
          <div class="cat-count">180+ designs &middot; Tennis, Bangle, Cuff, Charm</div>
          <span class="cat-cta">Explore Bracelets <i class="fas fa-arrow-right"></i></span>
        </div>
        <div class="cat-card-img">
          <!-- REPLACE WITH YOUR IMAGE -->
          <img src="https://media.istockphoto.com/id/1401114044/photo/woman-with-jewellery-bracelet-fashion-style.jpg?s=2048x2048&w=is&k=20&c=_C0RNui9_-gr7_pIhOwvjo76Z8fUg06u5Ss5edT66oI=" alt="Bracelets Collection">
        </div>
      </a>

    </div>

    <!-- MINI ROW -->
    <div class="mini-row">
      <a href="size.jsp" class="mini-card">
        <div class="mini-icon"><i class="fas fa-ruler"></i></div>
        <div class="mini-name">Size Guide</div>
        <div class="mini-desc">Find your perfect ring or bracelet fit</div>
      </a>
    </div>

  </div>
</div>

<!-- TRUST STRIP -->
<div class="trust-strip">
  <div class="trust-inner">
    <div class="trust-item"><i class="fas fa-certificate"></i> Certified &amp; Hallmarked</div>
    <div class="trust-item"><i class="fas fa-shipping-fast"></i> Free Insured Shipping</div>
    <div class="trust-item"><i class="fas fa-undo"></i> Lifetime Exchange</div>
    <div class="trust-item"><i class="fas fa-headset"></i> Expert Jewellery Advice</div>
  </div>
</div>

<!-- FOOTER -->
<footer class="footer">
  <div class="footer-row">
    <a href="index.jsp" class="footer-logo">LUMIERE<em>.</em></a>
    <div class="footer-links">
      <a href="#">About</a>
      <a href="size.jsp">Size Guide</a>
      <a href="#">Returns</a>
      <a href="#">Contact</a>
      <a href="#">Privacy</a>
    </div>
    <div class="footer-copy">&copy; 2026 LUMIERE Fine Jewellery</div>
  </div>
</footer>

<div class="toast" id="toastEl"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<script>
window.addEventListener('scroll', function(){
  document.getElementById('navbar').style.boxShadow = window.scrollY > 20 ? '0 2px 20px rgba(24,22,15,.07)' : 'none';
});
function toast(msg){
  var t = document.getElementById('toastEl');
  document.getElementById('toastMsg').textContent = msg;
  t.classList.add('on');
  setTimeout(function(){ t.classList.remove('on'); }, 2600);
}
</script>
</body>
</html>
