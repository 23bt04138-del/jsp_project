<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Wishlist — LUMIÈRE Fine Jewellery</title>
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;1,300;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
:root{
  --ink:#18160F;--gold:#A8834A;--gold-lt:#C9A96E;--stone:#F7F4EF;
  --warm:#EDE8DF;--muted:#8A8278;--border:rgba(168,131,74,0.18);--white:#FFFFFF;--danger:#b33a2e;
}
html{scroll-behavior:smooth}
body{font-family:'Inter',sans-serif;background:var(--stone);color:var(--ink);font-size:14px;display:flex;flex-direction:column;min-height:100vh;}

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

/* WRAP */
.wrap{max-width:1100px;margin:0 auto;padding:0 32px;flex:1;}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.page-header{padding:14px 0 28px;border-bottom:1px solid var(--border);margin-bottom:36px;display:flex;align-items:flex-end;justify-content:space-between;flex-wrap:wrap;gap:14px}
.page-header-left{}
.page-title{font-family:'Cormorant Garamond',serif;font-size:clamp(28px,4vw,42px);font-weight:300;color:var(--ink)}
.page-sub{font-size:12px;color:var(--muted);margin-top:6px}
.header-actions{display:flex;gap:12px;align-items:center}
.btn-outline{background:none;color:var(--ink);border:1px solid var(--border);padding:10px 22px;font-size:10px;letter-spacing:2px;text-transform:uppercase;font-family:inherit;cursor:pointer;transition:all .2s;text-decoration:none;display:inline-block}
.btn-outline:hover{border-color:var(--gold);color:var(--gold)}
.btn-gold{background:var(--gold);color:var(--white);border:none;padding:11px 24px;font-size:10px;letter-spacing:2px;text-transform:uppercase;font-family:inherit;cursor:pointer;transition:background .2s;text-decoration:none;display:inline-block}
.btn-gold:hover{background:var(--gold-lt)}
.btn-danger{background:none;color:var(--muted);border:1px solid var(--border);padding:10px 18px;font-size:10px;letter-spacing:1.5px;text-transform:uppercase;font-family:inherit;cursor:pointer;transition:all .2s}
.btn-danger:hover{border-color:var(--danger);color:var(--danger)}

/* EMPTY */
.wish-empty{text-align:center;padding:100px 40px;background:var(--white);border:1px solid var(--border);margin-bottom:60px}
.wish-empty i{font-size:44px;color:var(--border);display:block;margin-bottom:20px}
.wish-empty-title{font-family:'Cormorant Garamond',serif;font-size:28px;font-weight:300;color:var(--ink);margin-bottom:10px}
.wish-empty-sub{font-size:13px;color:var(--muted);margin-bottom:30px;line-height:1.8;max-width:360px;margin-left:auto;margin-right:auto}

/* WISH GRID */
.wish-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:16px}
.wish-card{background:var(--white);border:1px solid var(--border);position:relative;overflow:hidden;transition:box-shadow .25s}
.wish-card:hover{box-shadow:0 6px 32px rgba(24,22,15,.1)}
.wish-card-img{aspect-ratio:1/1.05;background:var(--warm);display:flex;align-items:center;justify-content:center;font-size:48px;color:var(--gold);border-bottom:1px solid var(--border);overflow:hidden;}
.wish-card-img i{opacity:.35;transition:opacity .3s;}
.wish-card:hover .wish-card-img i{opacity:.55;}
.wish-card-img img{width:100%;height:100%;object-fit:cover;transition:transform .4s;}
.wish-card:hover .wish-card-img img{transform:scale(1.06);}
.wish-remove-btn{position:absolute;top:10px;right:10px;width:28px;height:28px;background:var(--white);border:1px solid var(--border);border-radius:50%;display:flex;align-items:center;justify-content:center;cursor:pointer;font-size:12px;color:var(--muted);transition:all .2s}
.wish-remove-btn:hover{color:var(--danger);border-color:var(--danger)}
.wish-card-body{padding:14px}
.wish-card-brand{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:3px}
.wish-card-name{font-family:'Cormorant Garamond',serif;font-size:15px;color:var(--ink);margin-bottom:8px;line-height:1.3}
.wish-card-price{display:flex;align-items:center;gap:8px;margin-bottom:12px}
.price-now{font-size:14px;font-weight:500;color:var(--ink)}
.wish-card-add{width:100%;background:var(--ink);color:var(--white);border:none;padding:10px;font-size:10px;letter-spacing:2px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s}
.wish-card-add:hover{background:var(--gold)}

/* BOTTOM STRIP */
.wish-bottom{display:flex;align-items:center;justify-content:space-between;padding:16px 0 60px;flex-wrap:wrap;gap:12px}

/* TOAST */
.toast{position:fixed;bottom:22px;right:22px;background:var(--ink);color:var(--stone);padding:11px 18px;border-left:2px solid var(--gold);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s}
.toast.on{transform:translateY(0);opacity:1}
.toast i{color:var(--gold);font-size:13px}

/* FOOTER */
.footer{background:#110e09;color:rgba(247,244,239,.45);padding:28px 32px;margin-top:auto;}
.footer-row{max-width:1100px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:16px}
.footer-logo{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:300;letter-spacing:5px;color:var(--stone);text-decoration:none}
.footer-logo em{color:var(--gold);font-style:normal}
.footer-links{display:flex;gap:18px;flex-wrap:wrap}
.footer-links a{font-size:11px;color:rgba(247,244,239,.4);text-decoration:none}
.footer-links a:hover{color:var(--gold)}
.footer-copy{font-size:11px;color:rgba(247,244,239,.3)}


@media(max-width:1024px){.wish-grid{grid-template-columns:repeat(3,1fr)}}
@media(max-width:700px){.wish-grid{grid-template-columns:repeat(2,1fr)}.wrap{padding:0 16px}}
@media(max-width:768px){.nav-links,.nav-auth{display:none}.logo{font-size:19px;letter-spacing:4px}.page-header{flex-direction:column;align-items:flex-start}}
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
      <a href="wishlist.jsp" class="nav-icon active" title="Wishlist" style="color:var(--gold)">
        <i class="fas fa-heart"></i>
        <span class="icon-badge" id="wishBadge" style="display:none">0</span>
      </a>
      <a href="addtobag.jsp" class="nav-icon" title="Bag" style="position:relative">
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

<div class="wrap">
  <div class="breadcrumb">
    <a href="index.jsp">Home</a> / Wishlist
  </div>
  <div class="page-header">
    <div class="page-header-left">
      <h1 class="page-title">My Wishlist</h1>
      <p class="page-sub" id="wishSubLabel">Your saved pieces</p>
    </div>
    <div class="header-actions">
      <button class="btn-gold" onclick="moveAllToCart()"><i class="fas fa-shopping-bag"></i> &nbsp;Move All to Bag</button>
      <button class="btn-danger" onclick="clearWishlist()">Clear All</button>
    </div>
  </div>

  <div id="wishContainer"></div>

  <div class="wish-bottom" id="wishBottom" style="display:none">
    <a href="product.jsp?cat=rings" class="btn-outline"><i class="fas fa-arrow-left"></i> &nbsp;Keep Browsing</a>
    <button class="btn-gold" onclick="moveAllToCart()"><i class="fas fa-shopping-bag"></i> &nbsp;Move All to Bag</button>
  </div>
</div>

<footer class="footer">
  <div class="footer-row">
    <a href="index.jsp" class="footer-logo">LUMIÈRE<em>.</em></a>
    <div class="footer-links">
      <a href="#">About</a><a href="size.jsp">Size Guide</a>
      <a href="#">Returns</a><a href="#">Contact</a><a href="#">Privacy</a>
    </div>
    <div class="footer-copy">&copy; 2026 LUMIÈRE Fine Jewellery</div>
  </div>
</footer>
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
  var cart=getCart();
  var wish=getWish();
  var cartTotal=cart.reduce(function(s,i){ return s+i.qty; },0);
  document.getElementById('cartBadge').textContent=cartTotal;
  var wb=document.getElementById('wishBadge');
  if(wish.length>0){ wb.style.display='flex'; wb.textContent=wish.length; }
  else { wb.style.display='none'; }
}

function renderWishlist(){
  var wish=getWish();
  var container=document.getElementById('wishContainer');
  var bottom=document.getElementById('wishBottom');
  var sub=document.getElementById('wishSubLabel');
  sub.textContent=wish.length+' saved piece'+(wish.length!==1?'s':'');

  if(wish.length===0){
    bottom.style.display='none';
    container.innerHTML=
      '<div class="wish-empty">' +
        '<i class="far fa-heart"></i>' +
        '<div class="wish-empty-title">Your wishlist is empty</div>' +
        '<div class="wish-empty-sub">Tap the heart on any piece while browsing to save it here. Your curated edit, always within reach.</div>' +
        '<a href="product.jsp?cat=rings" class="btn-gold">Discover Pieces</a>' +
      '</div>';
    return;
  }

  bottom.style.display='flex';
  var html='<div class="wish-grid">';
  wish.forEach(function(item, idx){
    var icon = item.icon || 'fas fa-gem';
    var brand = item.brand || '';
    html +=
      '<div class="wish-card">' +
        '<div class="wish-card-img" style="overflow:hidden;padding:0;">' +
  (item.image
    ? '<img src="' + item.image + '" alt="' + item.name + '" style="width:100%;height:100%;object-fit:cover;">'
    : '<i class="fas fa-gem"></i>') +
'</div>' +
        '<button class="wish-remove-btn" onclick="removeFromWish(' + idx + ')" title="Remove"><i class="fas fa-times"></i></button>' +
        '<div class="wish-card-body">' +
          '<div class="wish-card-brand">' + brand + '</div>' +
          '<div class="wish-card-name">' + item.name + '</div>' +
          '<div class="wish-card-price">' +
            '<span class="price-now">' + fmtPrice(item.price) + '</span>' +
          '</div>' +
          '<button class="wish-card-add" onclick="addOneToCart(' + idx + ')">Add to Bag</button>' +
        '</div>' +
      '</div>';
  });
  html+='</div>';
  container.innerHTML=html;
}

function removeFromWish(idx){
  var wish=getWish();
  var name=wish[idx].name;
  wish.splice(idx,1);
  saveWish(wish);
  renderWishlist();
  updateBadges();
  toast('Removed \u2014 '+name);
}

function addOneToCart(idx){
  var wish=getWish();
  var item=wish[idx];
  var cart=getCart();
  var ex=cart.find(function(c){ return c.name===item.name; });
  if(ex) ex.qty++;
  else cart.push({name:item.name,brand:item.brand,price:item.price,icon:item.icon,qty:1});
  saveCart(cart);
  wish.splice(idx,1);
  saveWish(wish);
  renderWishlist();
  updateBadges();
  toast('\u2746 Added to bag \u2014 '+item.name);
}

function moveAllToCart(){
  var wish=getWish();
  if(wish.length===0){ toast('Your wishlist is empty'); return; }
  var cart=getCart();
  wish.forEach(function(item){
    var ex=cart.find(function(c){ return c.name===item.name; });
    if(ex) ex.qty++;
    else cart.push({name:item.name,brand:item.brand,price:item.price,icon:item.icon,qty:1});
  });
  saveCart(cart);
  saveWish([]);
  updateBadges();
  toast('\u2746 All items moved to bag!');
  setTimeout(function(){ window.location.href='addtobag.jsp'; },900);
}

function clearWishlist(){
  if(getWish().length===0){ toast('Wishlist is already empty'); return; }
  if(!confirm('Remove all items from your wishlist?')) return;
  saveWish([]);
  renderWishlist();
  updateBadges();
  toast('Wishlist cleared');
}

window.addEventListener('DOMContentLoaded',function(){
  renderWishlist();
  updateBadges();
});
</script>
</body>
</html>
