<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Earrings — LUMIÈRE</title>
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

.navbar{position:sticky;top:0;z-index:999;background:var(--stone);border-bottom:1px solid var(--border);transition:box-shadow .2s}
.nav-inner{max-width:1100px;margin:0 auto;display:flex;align-items:center;padding:0 32px;height:96px;gap:32px}
.logo{font-family:'Cormorant Garamond',serif;font-size:30px;font-weight:300;letter-spacing:10px;color:var(--ink);text-decoration:none;text-transform:uppercase;flex-shrink:0}
.logo em{color:var(--gold);font-style:normal}
.nav-links{display:flex;gap:24px;flex:1}
.nav-link{font-size:12px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);text-decoration:none;position:relative;white-space:nowrap}
.nav-link::after{content:'';position:absolute;bottom:-3px;left:0;right:0;height:1px;background:var(--gold);transform:scaleX(0);transition:transform .25s}
.nav-link:hover{color:var(--ink)}.nav-link:hover::after{transform:scaleX(1)}
.nav-link.active{color:var(--gold)}.nav-link.active::after{transform:scaleX(1)}
.nav-right{display:flex;align-items:center;gap:20px;margin-left:auto}
.nav-icon{color:var(--muted);font-size:20px;cursor:pointer;text-decoration:none;position:relative}
.nav-icon:hover{color:var(--gold)}
.cart-badge{position:absolute;top:-6px;right:-7px;background:var(--gold);color:var(--ink);font-size:9px;font-weight:600;border-radius:50%;width:16px;height:16px;display:flex;align-items:center;justify-content:center}
.nav-auth{display:flex;align-items:center;gap:14px;margin-left:6px;padding-left:18px;border-left:1px solid var(--border)}
.nav-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);text-decoration:none}
.nav-auth-link:hover{color:var(--gold)}
.nav-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--white);background:var(--gold);padding:10px 22px;text-decoration:none;transition:background .2s}
.nav-auth-btn:hover{background:var(--gold-lt)}

.wrap{max-width:1100px;margin:0 auto;padding:0 32px}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.page-header{padding:14px 0 26px;border-bottom:1px solid var(--border)}
.page-title{font-family:'Cormorant Garamond',serif;font-size:clamp(30px,4vw,44px);font-weight:300;color:var(--ink)}
.page-sub{font-size:12px;color:var(--muted);margin-top:6px;letter-spacing:.5px}

.filter-bar{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:16px;padding:20px 0;border-bottom:1px solid var(--border);margin-bottom:28px}
.filter-groups{display:flex;flex-wrap:wrap;gap:18px;align-items:center}
.filter-group{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.filter-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-right:2px}
.filter-chip{background:var(--white);border:1px solid var(--border);padding:7px 14px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--ink);cursor:pointer;font-family:inherit;transition:all .2s}
.filter-chip:hover{border-color:var(--gold)}
.filter-chip.active{background:var(--ink);color:var(--white);border-color:var(--ink)}
.sort-select{background:var(--white);border:1px solid var(--border);padding:8px 12px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--ink);cursor:pointer;font-family:inherit}

.products-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;padding-bottom:60px}
.pcard{cursor:pointer;position:relative}
.pcard.hidden{display:none}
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
.no-results{display:none;text-align:center;padding:60px 0;color:var(--muted);font-size:13px}

.footer{background:#110e09;color:rgba(247,244,239,.45);padding:28px 32px}
.footer-row{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:16px}
.footer-logo{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;letter-spacing:5px;color:var(--stone);text-decoration:none}
.footer-logo em{color:var(--gold);font-style:normal}
.footer-links{display:flex;gap:18px;flex-wrap:wrap}
.footer-links a{font-size:11px;color:rgba(247,244,239,.4);text-decoration:none}
.footer-links a:hover{color:var(--gold)}
.footer-copy{font-size:11px;color:rgba(247,244,239,.3)}

.toast{position:fixed;bottom:22px;right:22px;background:var(--ink);color:var(--stone);padding:11px 18px;border-left:2px solid var(--gold);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s}
.toast.on{transform:translateY(0);opacity:1}
.toast i{color:var(--gold);font-size:13px}

@media(max-width:1024px){.products-grid{grid-template-columns:repeat(3,1fr)}}
@media(max-width:768px){
  .nav-links{display:none}
  .logo{font-size:19px;letter-spacing:4px}
  .wrap{padding:0 16px}
  .filter-bar{flex-direction:column;align-items:flex-start}
  .products-grid{grid-template-columns:repeat(2,1fr);gap:12px}
  .footer-row{flex-direction:column;text-align:center}
}
</style>
</head>
<body>

<nav class="navbar" id="navbar">
  <div class="nav-inner">
    <a href="lumiere-index.jsp" class="logo">LUMIÈRE<em>.</em></a>
    <div class="nav-links">
      <a href="lumiere-index.jsp" class="nav-link">New In</a>
      <a href="rings.jsp" class="nav-link">Rings</a>
      <a href="necklaces.jsp" class="nav-link">Necklaces</a>
      <a href="bracelets.jsp" class="nav-link">Bracelets</a>
      <a href="earrings.jsp" class="nav-link active">Earrings</a>
    </div>
    <div class="nav-right">
      <a href="#" class="nav-icon"><i class="fas fa-search"></i></a>
      <a href="#" class="nav-icon"><i class="far fa-heart"></i></a>
      <a href="#" class="nav-icon" style="position:relative"><i class="fas fa-shopping-bag"></i><span class="cart-badge">2</span></a>
      <div class="nav-auth">
        <a href="login.jsp" class="nav-auth-link">Login</a>
        <a href="register.jsp" class="nav-auth-btn">Register</a>
      </div>
    </div>
  </div>
</nav>

<div class="wrap">
  <div class="breadcrumb"><a href="lumiere-index.jsp">Home</a> / Earrings</div>
  <div class="page-header">
    <h1 class="page-title">Earrings</h1>
    <p class="page-sub"><span id="resultCount">9</span> of 200+ designs</p>
  </div>

  <div class="filter-bar">
    <div class="filter-groups">
      <div class="filter-group">
        <span class="filter-label">Price</span>
        <button class="filter-chip active" data-min="0" data-max="999999999" onclick="setPrice(this)">All</button>
        <button class="filter-chip" data-min="0" data-max="9999" onclick="setPrice(this)">Under ₹10,000</button>
        <button class="filter-chip" data-min="10000" data-max="30000" onclick="setPrice(this)">₹10,000–₹30,000</button>
        <button class="filter-chip" data-min="30000" data-max="60000" onclick="setPrice(this)">₹30,000–₹60,000</button>
        <button class="filter-chip" data-min="60000" data-max="999999999" onclick="setPrice(this)">₹60,000+</button>
      </div>
      <div class="filter-group">
        <span class="filter-label">Style</span>
        <button class="filter-chip active" data-style="all" onclick="setStyle(this)">All</button>
        <button class="filter-chip" data-style="stud" onclick="setStyle(this)">Studs</button>
        <button class="filter-chip" data-style="drop" onclick="setStyle(this)">Drop</button>
        <button class="filter-chip" data-style="hoop" onclick="setStyle(this)">Hoops</button>
        <button class="filter-chip" data-style="chandelier" onclick="setStyle(this)">Chandelier</button>
      </div>
    </div>
    <select class="sort-select" onchange="sortProducts(this.value)">
      <option value="default">Sort: Recommended</option>
      <option value="price-asc">Price: Low to High</option>
      <option value="price-desc">Price: High to Low</option>
    </select>
  </div>

  <div class="products-grid" id="productsGrid">

    <div class="pcard" data-price="38000" data-style="stud" data-order="1">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div>
      <div class="p-name">Solitaire Diamond Studs</div>
      <div class="p-price"><span class="price-now">₹38,000</span><span class="price-was">₹48,000</span><span class="price-off">21% off</span></div>
    </div>

    <div class="pcard" data-price="6400" data-style="hoop" data-order="2">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div>
      <div class="p-name">Classic Huggie Hoops</div>
      <div class="p-price"><span class="price-now">₹6,400</span><span class="price-was">₹8,200</span><span class="price-off">22% off</span></div>
    </div>

    <div class="pcard" data-price="29500" data-style="drop" data-order="3">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div>
      <div class="p-name">Pearl & Diamond Drop Earrings</div>
      <div class="p-price"><span class="price-now">₹29,500</span></div>
    </div>

    <div class="pcard" data-price="86000" data-style="chandelier" data-order="4">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">Platinum</div>
      <div class="p-name">Éclat Chandelier Earrings</div>
      <div class="p-price"><span class="price-now">₹86,000</span></div>
    </div>

    <div class="pcard" data-price="4200" data-style="stud" data-order="5">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">Sterling Silver</div>
      <div class="p-name">Moonstone Stud Earrings</div>
      <div class="p-price"><span class="price-now">₹4,200</span><span class="price-was">₹5,500</span><span class="price-off">24% off</span></div>
    </div>

    <div class="pcard" data-price="18900" data-style="hoop" data-order="6">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div>
      <div class="p-name">Diamond-Pavé Hoop Earrings</div>
      <div class="p-price"><span class="price-now">₹18,900</span><span class="price-was">₹24,000</span><span class="price-off">21% off</span></div>
    </div>

    <div class="pcard" data-price="55000" data-style="chandelier" data-order="7">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge new-badge">New</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K Gold</div>
      <div class="p-name">Emerald Cascade Chandelier</div>
      <div class="p-price"><span class="price-now">₹55,000</span></div>
    </div>

    <div class="pcard" data-price="14500" data-style="drop" data-order="8">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <span class="badge">Bestseller</span>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">18K Rose Gold</div>
      <div class="p-name">Garnet Teardrop Earrings</div>
      <div class="p-price"><span class="price-now">₹14,500</span><span class="price-was">₹18,500</span><span class="price-off">22% off</span></div>
    </div>

    <div class="pcard" data-price="8800" data-style="hoop" data-order="9">
      <div class="pcard-img">
        <div class="pcard-img-inner"><i class="fas fa-star-of-david"></i></div>
        <button class="wish-btn" onclick="toggleWish(this,event)"><i class="far fa-heart"></i></button>
        <button class="quick-add" onclick="toast('✦ Added to bag')">Add to Bag</button>
      </div>
      <div class="p-brand">14K Gold</div>
      <div class="p-name">Twisted Gold Hoop Earrings</div>
      <div class="p-price"><span class="price-now">₹8,800</span><span class="price-was">₹11,000</span><span class="price-off">20% off</span></div>
    </div>

  </div>
  <p class="no-results" id="noResults">No earrings match these filters — try widening your price or style selection.</p>
</div>

<footer class="footer">
  <div class="footer-row">
    <a href="lumiere-index.jsp" class="footer-logo">LUMIÈRE<em>.</em></a>
    <div class="footer-links">
      <a href="#">About</a>
      <a href="#">Size Guide</a>
      <a href="#">Returns</a>
      <a href="#">Contact</a>
      <a href="#">Privacy</a>
    </div>
    <div class="footer-copy">© 2026 LUMIÈRE Fine Jewellery</div>
  </div>
</footer>

<div class="toast" id="toastEl"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<script>
window.addEventListener('scroll',()=>document.getElementById('navbar').style.boxShadow=window.scrollY>20?'0 2px 20px rgba(24,22,15,.06)':'none');
function toggleWish(btn,e){e.stopPropagation();btn.classList.toggle('on');btn.querySelector('i').className=btn.classList.contains('on')?'fas fa-heart':'far fa-heart';toast(btn.classList.contains('on')?'✦ Saved to Wishlist':'Removed from Wishlist')}
function toast(msg){const t=document.getElementById('toastEl');document.getElementById('toastMsg').textContent=msg;t.classList.add('on');setTimeout(()=>t.classList.remove('on'),2600)}

let priceMin=0,priceMax=999999999,styleSel='all';

function setPrice(btn){
  btn.parentElement.querySelectorAll('.filter-chip').forEach(c=>c.classList.remove('active'));
  btn.classList.add('active');
  priceMin=parseInt(btn.dataset.min);priceMax=parseInt(btn.dataset.max);
  applyFilters();
}
function setStyle(btn){
  btn.parentElement.querySelectorAll('.filter-chip').forEach(c=>c.classList.remove('active'));
  btn.classList.add('active');
  styleSel=btn.dataset.style;
  applyFilters();
}
function applyFilters(){
  let visible=0;
  document.querySelectorAll('.pcard').forEach(card=>{
    const price=parseInt(card.dataset.price);
    const style=card.dataset.style;
    const priceOk=price>=priceMin&&price<=priceMax;
    const styleOk=styleSel==='all'||style===styleSel;
    const show=priceOk&&styleOk;
    card.classList.toggle('hidden',!show);
    if(show)visible++;
  });
  document.getElementById('resultCount').textContent=visible;
  document.getElementById('noResults').style.display=visible===0?'block':'none';
}
function sortProducts(mode){
  const grid=document.getElementById('productsGrid');
  const cards=Array.from(grid.children);
  if(mode==='default')cards.sort((a,b)=>parseInt(a.dataset.order)-parseInt(b.dataset.order));
  else if(mode==='price-asc')cards.sort((a,b)=>parseInt(a.dataset.price)-parseInt(b.dataset.price));
  else if(mode==='price-desc')cards.sort((a,b)=>parseInt(b.dataset.price)-parseInt(a.dataset.price));
  cards.forEach(c=>grid.appendChild(c));
}
</script>
</body>
</html>
