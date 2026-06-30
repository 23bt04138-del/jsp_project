<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>LUMIÈRE — Fine Jewellery</title>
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

/* NAV — loaded from navbar-styles.jsp */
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
.drawer-link.active,.drawer-link:hover{color:var(--gold)}
.drawer-auth{display:flex;gap:16px;padding-top:20px;align-items:center}
.drawer-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none}
.drawer-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:9px 18px;text-decoration:none}

/* HERO — single column, centered */
.hero{background:var(--warm);border-bottom:1px solid var(--border)}
.hero-inner{max-width:600px;margin:0 auto;padding:84px 32px;text-align:center}
.hero-eyebrow{font-size:10px;letter-spacing:4px;text-transform:uppercase;color:var(--gold);margin-bottom:16px;font-weight:500}
.hero-title{font-family:'Cormorant Garamond',serif;font-size:clamp(38px,5vw,60px);font-weight:300;line-height:1.1;margin-bottom:18px;color:var(--ink)}
.hero-title em{font-style:italic;color:var(--gold)}
.hero-line{width:48px;height:1px;background:var(--gold);margin:0 auto 22px}
.hero-sub{font-size:13px;color:var(--muted);line-height:1.8;max-width:380px;margin:0 auto 32px}
.hero-actions{display:flex;align-items:center;justify-content:center;gap:20px}
.btn-primary{background:var(--gold);color:var(--white);padding:13px 32px;font-size:10px;font-weight:500;letter-spacing:2.5px;text-transform:uppercase;text-decoration:none;transition:background .2s;border:none;cursor:pointer;display:inline-block}
.btn-primary:hover{background:var(--gold-lt)}
.btn-link{font-size:11px;letter-spacing:1.5px;color:var(--ink);text-decoration:none;text-transform:uppercase;border-bottom:1px solid var(--border);padding-bottom:2px}
.btn-link:hover{border-color:var(--gold)}

/* TRUST ROW — compact, one line each */
.trust-row{max-width:1100px;margin:0 auto;padding:24px 32px;display:flex;justify-content:center;gap:48px;flex-wrap:wrap;border-bottom:1px solid var(--border)}
.trust-item{display:flex;align-items:center;gap:10px;font-size:11px;letter-spacing:.5px;color:var(--muted)}
.trust-item i{color:var(--gold);font-size:15px}

/* SECTION COMMON */
.section{padding:56px 32px;max-width:1100px;margin:0 auto}
.section-head{margin-bottom:32px}
.section-head.center{text-align:center}
.eyebrow{font-size:10px;letter-spacing:3.5px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:8px}
.section-title{font-family:'Cormorant Garamond',serif;font-size:clamp(26px,3vw,38px);font-weight:300;line-height:1.1;color:var(--ink)}
.section-title em{font-style:italic;color:var(--gold)}
.view-all{font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--gold);text-decoration:none;font-weight:500;display:inline-flex;align-items:center;gap:6px;border-bottom:1px solid var(--border);padding-bottom:2px}
.view-all:hover{border-color:var(--gold)}

/* CATEGORIES */
.cat-grid{display:grid;grid-template-columns:repeat(5,1fr);gap:12px}
.cat-card{background:var(--white);border:1px solid var(--border);padding:26px 16px;text-align:center;cursor:pointer;transition:all .25s;position:relative;overflow:hidden;text-decoration:none;display:block}
.cat-card::before{content:'';position:absolute;bottom:0;left:0;right:0;height:2px;background:var(--gold);transform:scaleX(0);transition:transform .3s}
.cat-card:hover{border-color:var(--gold-lt)}.cat-card:hover::before{transform:scaleX(1)}
.cat-icon{font-size:22px;color:var(--gold);margin-bottom:10px;display:block}
.cat-name{font-family:'Cormorant Garamond',serif;font-size:17px;font-weight:400;color:var(--ink);margin-bottom:3px}
.cat-count{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted)}

/* PRODUCTS */
.products-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.pcard{cursor:pointer;position:relative}
.pcard-img{background:var(--warm);border:1px solid var(--border);position:relative;overflow:hidden;margin-bottom:12px;aspect-ratio:1/1.1}
.pcard-img-inner{width:100%;height:100%;display:flex;align-items:center;justify-content:center;font-size:48px;color:var(--gold);opacity:.35;transition:all .4s}
.pcard:hover .pcard-img-inner{opacity:.55;transform:scale(1.05)}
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
.pcard-img { overflow:hidden; }
/* SIZE-FINDER BANNER */
.fit-banner{background:var(--ink);text-align:center;padding:56px 32px}
.fit-icon{width:46px;height:46px;border-radius:50%;background:rgba(168,131,74,.15);display:flex;align-items:center;justify-content:center;margin:0 auto 18px;font-size:18px;color:var(--gold-lt)}
.fit-title{font-family:'Cormorant Garamond',serif;font-size:clamp(24px,3vw,34px);font-weight:300;color:var(--white);margin-bottom:10px}
.fit-title em{font-style:italic;color:var(--gold-lt)}
.fit-sub{font-size:13px;color:rgba(255,255,255,.45);max-width:380px;margin:0 auto 26px;line-height:1.7}

/* FOOTER — single row */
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
@media(max-width:1024px){
  .cat-grid{grid-template-columns:repeat(3,1fr)}
  .products-grid{grid-template-columns:repeat(3,1fr)}
}
@media(max-width:768px){
  .nav-links,.nav-right .nav-icon,.nav-auth{display:none!important}
  .nav-hamburger{display:flex}
  .logo{font-size:19px;letter-spacing:4px}
  .section{padding:40px 16px}
  .cat-grid{grid-template-columns:repeat(2,1fr)}
  .products-grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .trust-row{gap:24px;padding:18px 16px}
  .footer-row{flex-direction:column;text-align:center}
}
</style>
</head>
<body>

<% request.setAttribute("activePage", "home"); %>
<%@ include file="navbar.jsp" %>

<!-- HERO -->
<section class="hero">
  <div class="hero-inner">
    <div class="hero-eyebrow">Summer Collection 2026</div>
    <h1 class="hero-title">Adorned in <em>Pure</em> Light</h1>
    <div class="hero-line"></div>
    <p class="hero-sub">Handcrafted fine jewellery where artistry meets elegance — every piece tells a story.</p>
    <div class="hero-actions">
      <a href="#" class="btn-primary">Explore Collection</a>
      <a href="#" class="btn-link">View Lookbook →</a>
    </div>
  </div>
</section>

<!-- TRUST ROW -->
<div class="trust-row">
  <div class="trust-item"><i class="fas fa-certificate"></i> Certified &amp; Hallmarked</div>
  <div class="trust-item"><i class="fas fa-shipping-fast"></i> Free Insured Shipping</div>
  <div class="trust-item"><i class="fas fa-undo"></i> Lifetime Exchange</div>
</div>

<!-- CATEGORIES -->
<div class="section">
  <div class="section-head center">
    <div class="eyebrow">Browse by Type</div>
    <h2 class="section-title">Shop by <em>Category</em></h2>
  </div>
  <div class="cat-grid">
    <a href="product.jsp?cat=rings"     class="cat-card"><span class="cat-icon"><i class="fas fa-ring"></i></span><div class="cat-name">Rings</div><div class="cat-count">240+ designs</div></a>
    <a href="product.jsp?cat=necklaces" class="cat-card"><span class="cat-icon"><i class="fas fa-gem"></i></span><div class="cat-name">Necklaces</div><div class="cat-count">310+ designs</div></a>
    <a href="product.jsp?cat=bracelets" class="cat-card"><span class="cat-icon"><i class="fas fa-circle-notch"></i></span><div class="cat-name">Bracelets</div><div class="cat-count">180+ designs</div></a>
    <a href="product.jsp?cat=earrings"  class="cat-card"><span class="cat-icon"><i class="fas fa-star"></i></span><div class="cat-name">Earrings</div><div class="cat-count">420+ designs</div></a>
    <a href="categories.jsp"            class="cat-card"><span class="cat-icon"><i class="fas fa-box-open"></i></span><div class="cat-name">All Collections</div><div class="cat-count">See all categories</div></a>
  </div>
</div>


<!-- CURATED FOR YOU -->
<section class="section">
  <div style="display:flex;align-items:flex-end;justify-content:space-between;margin-bottom:26px">
    <div><div class="eyebrow">Picked for You</div><h2 class="section-title">Curated <em>For You</em></h2></div>
    <a href="#" class="view-all">View All <i class="fas fa-arrow-right"></i></a>
  </div>
  <div class="products-grid">

    <!-- CARD 1 -->
    <div class="pcard">
      <div class="pcard-img">
        <!-- ADD YOUR IMAGE LINK BELOW -->
        <img src="https://images.unsplash.com/photo-1603561591411-07134e71a2a9?w=400&q=80" alt="Eclat Solitaire Diamond Ring"
             style="width:100%;height:100%;object-fit:cover;display:block;">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div>
      <div class="p-name">&#201;clat Solitaire Diamond Ring</div>
      <div class="p-price"><span class="price-now">&#8377;42,500</span><span class="price-was">&#8377;55,000</span><span class="price-off">23% off</span></div>
    </div>

    <!-- CARD 2 -->
    <div class="pcard">
      <div class="pcard-img">
        <!-- ADD YOUR IMAGE LINK BELOW -->
        <img src="https://images.unsplash.com/photo-1708390307563-080a5bc126bf?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDN8fHxlbnwwfHx8fHw%3D" alt="Lumiere Pendant Necklace"
             style="width:100%;height:100%;object-fit:cover;display:block;">
        <span class="badge" style="background:var(--gold)">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">22K Gold</div>
      <div class="p-name">Lumi&#232;re Pendant Necklace</div>
      <div class="p-price"><span class="price-now">&#8377;18,900</span></div>
    </div>

    <!-- CARD 3 -->
    <div class="pcard">
      <div class="pcard-img">
        <!-- ADD YOUR IMAGE LINK BELOW -->
        <img src="https://i.pinimg.com/736x/f0/ab/4b/f0ab4b5ea0afd09284b83997f83921cc.jpg" alt="Cascade Pearl Drop Earrings"
             style="width:100%;height:100%;object-fit:cover;display:block;">
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div>
      <div class="p-name">Cascade Pearl Drop Earrings</div>
      <div class="p-price"><span class="price-now">&#8377;6,200</span><span class="price-was">&#8377;8,500</span><span class="price-off">27% off</span></div>
    </div>

    <!-- CARD 4 -->
    <div class="pcard">
      <div class="pcard-img">
        <!-- ADD YOUR IMAGE LINK BELOW -->
        <img src="https://media.istockphoto.com/id/92910038/photo/photo-of-a-diamond-tennis-bracelet.webp?a=1&b=1&s=612x612&w=0&k=20&c=xb5Wyrq2ASd4VssxFBp6ivCYXAjYc385HlgIWE1knAI=" alt="Etoile Diamond Tennis Bracelet"
             style="width:100%;height:100%;object-fit:cover;display:block;">
        <button class="wish-btn" onclick="toggleWish(this)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K White Gold</div>
      <div class="p-name">&#201;toile Diamond Tennis Bracelet</div>
      <div class="p-price"><span class="price-now">&#8377;89,000</span></div>
    </div>

  </div>
</section>

<!-- RING SIZE FINDER BANNER -->
<div class="fit-banner">
  <div class="fit-icon"><i class="fas fa-comment-dots"></i></div>
  <h2 class="fit-title">Not sure of your <em>ring size</em>?</h2>
  <p class="fit-sub">Chat with our fit assistant for an instant, accurate size recommendation &mdash; no measuring tape needed.</p>
  <a href="size.jsp" class="btn-primary">Find My Size</a>
</div>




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
    <div class="footer-copy">© 2026 LUMIÈRE Fine Jewellery</div>
  </div>
</footer>

<!-- TOAST -->
<div class="toast" id="toastEl"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<script>
window.addEventListener('scroll',()=>document.getElementById('navbar').style.boxShadow=window.scrollY>20?'0 2px 20px rgba(24,22,15,.06)':'none');
// Mobile hamburger toggle
document.getElementById('navHamburger').addEventListener('click',function(){this.classList.toggle('open');document.getElementById('navDrawer').classList.toggle('open')});
function toggleWish(btn){btn.classList.toggle('on');btn.querySelector('i').className=btn.classList.contains('on')?'fas fa-heart':'far fa-heart';toast(btn.classList.contains('on')?'✦ Saved to Wishlist':'Removed from Wishlist')}
function toast(msg){const t=document.getElementById('toastEl');document.getElementById('toastMsg').textContent=msg;t.classList.add('on');setTimeout(()=>t.classList.remove('on'),2600)}
</script>
</body>
</html>
