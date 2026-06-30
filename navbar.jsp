<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
{
  String activePage = (String) request.getAttribute("activePage");
  if (activePage == null) activePage = "";

  String loggedInUser = (String) session.getAttribute("username");
  boolean isLoggedIn  = (loggedInUser != null && !loggedInUser.isEmpty());
  String firstName    = "";
  if (isLoggedIn) {
      firstName = loggedInUser.contains(" ") ? loggedInUser.split(" ")[0] : loggedInUser;
  }
  String loginSuccess = (String) session.getAttribute("loginSuccess");
  if (loginSuccess != null) session.removeAttribute("loginSuccess");
%>

<style>
  
.nav-auth{display:flex;align-items:center;gap:14px;margin-left:6px;padding-left:18px;border-left:1px solid var(--border,rgba(168,131,74,0.18));}
.nav-auth-link{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink,#18160F);text-decoration:none;transition:color .2s;white-space:nowrap;}
.nav-auth-link:hover{color:var(--gold,#A8834A);}
.nav-auth-btn{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:#fff;background:var(--gold,#A8834A);padding:9px 20px;text-decoration:none;transition:background .2s;white-space:nowrap;}
.nav-auth-btn:hover{background:var(--gold-lt,#C9A96E);}
.icon-badge{position:absolute;top:-6px;right:-7px;background:var(--gold,#A8834A);color:#fff;font-size:9px;font-weight:600;border-radius:50%;width:16px;height:16px;display:none;align-items:center;justify-content:center;pointer-events:none;z-index:1;}
.nav-icon{position:relative;display:inline-flex;align-items:center;justify-content:center;z-index:2;cursor:pointer;color:var(--muted,#8A8278);font-size:18px;text-decoration:none;transition:color .2s;}
.nav-icon:hover{color:var(--gold,#A8834A);}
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


/* USER DROPDOWN */
.nav-user{position:relative;display:flex;align-items:center;gap:8px;cursor:pointer;padding:6px 0;}
.nav-user-name{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink,#18160F);font-weight:500;white-space:nowrap;}
.nav-user-name em{color:var(--gold,#A8834A);font-style:normal;}
.nav-user-dropdown{position:absolute;top:calc(100% + 10px);right:0;background:#fff;border:1px solid var(--border,rgba(168,131,74,0.18));min-width:200px;box-shadow:0 8px 32px rgba(24,22,15,.10);z-index:9999;opacity:0;pointer-events:none;transform:translateY(6px);transition:all .2s;}
.nav-user:hover .nav-user-dropdown{opacity:1;pointer-events:all;transform:translateY(0);}
.nav-user-dropdown a,.nav-user-dropdown button{display:block;width:100%;text-align:left;padding:12px 18px;font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink,#18160F);text-decoration:none;background:none;border:none;border-bottom:1px solid var(--border,rgba(168,131,74,0.18));cursor:pointer;font-family:inherit;transition:background .15s;box-sizing:border-box;}
.nav-user-dropdown a:last-child,.nav-user-dropdown button:last-child{border-bottom:none;}
.nav-user-dropdown a:hover,.nav-user-dropdown button:hover{background:var(--warm,#EDE8DF);color:var(--gold,#A8834A);}
.nav-user-dropdown .logout-btn{color:#b33a2e;}
.nav-user-dropdown .logout-btn:hover{background:#fef2f2;color:#b33a2e;}
.nav-user-dropdown .user-info{padding:14px 18px;border-bottom:1px solid var(--border,rgba(168,131,74,0.18));cursor:default;background:var(--stone,#F7F4EF);}
.nav-user-dropdown .user-info:hover{background:var(--stone,#F7F4EF);color:var(--ink,#18160F);}
.nav-user-dropdown .user-info-name{font-family:'Cormorant Garamond',serif;font-size:15px;font-weight:400;color:var(--ink,#18160F);letter-spacing:0;text-transform:none;margin-bottom:2px;}
.nav-user-dropdown .user-info-email{font-size:10px;letter-spacing:.5px;text-transform:none;color:var(--muted,#8A8278);}

/* NAV TOAST */
.nav-toast{position:fixed;bottom:22px;right:22px;background:var(--ink,#18160F);color:var(--stone,#F7F4EF);padding:11px 18px;border-left:2px solid var(--gold,#A8834A);font-size:12px;display:flex;align-items:center;gap:8px;z-index:9999;transform:translateY(60px);opacity:0;transition:all .3s;pointer-events:none;}
.nav-toast.on{transform:translateY(0);opacity:1;}
.nav-toast i{color:var(--gold,#A8834A);}

/* SEARCH OVERLAY */
.search-overlay{position:fixed;inset:0;background:rgba(24,22,15,.55);z-index:2000;opacity:0;pointer-events:none;transition:opacity .25s}
.search-overlay.open{opacity:1;pointer-events:all}
.search-box{position:absolute;top:0;left:0;right:0;background:var(--stone,#F7F4EF);padding:28px 32px 24px;box-shadow:0 8px 40px rgba(24,22,15,.12);transform:translateY(-100%);transition:transform .3s cubic-bezier(.4,0,.2,1)}
.search-overlay.open .search-box{transform:translateY(0)}
.search-inner{max-width:720px;margin:0 auto}
.search-row{display:flex;align-items:center;gap:0;border-bottom:2px solid var(--gold,#A8834A);padding-bottom:8px;margin-bottom:18px}
.search-row i{font-size:18px;color:var(--gold,#A8834A);margin-right:12px}
.search-input{flex:1;background:none;border:none;outline:none;font-family:'Cormorant Garamond',serif;font-size:24px;font-weight:300;color:var(--ink,#18160F);letter-spacing:1px}
.search-input::placeholder{color:var(--muted,#8A8278)}
.search-close{background:none;border:none;cursor:pointer;font-size:20px;color:var(--muted,#8A8278);padding:4px;transition:color .2s}
.search-close:hover{color:var(--ink,#18160F)}
.search-hints{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted,#8A8278);margin-bottom:12px}
.search-tags{display:flex;gap:8px;flex-wrap:wrap}
.search-tag{font-size:11px;letter-spacing:1px;text-transform:uppercase;padding:6px 14px;border:1px solid var(--border,rgba(168,131,74,0.18));color:var(--muted,#8A8278);cursor:pointer;background:none;font-family:inherit;transition:all .2s}
.search-tag:hover{border-color:var(--gold,#A8834A);color:var(--gold,#A8834A)}
.search-results{margin-top:18px;max-height:320px;overflow-y:auto}
.search-result-item{display:flex;align-items:center;gap:14px;padding:11px 0;border-bottom:1px solid var(--border,rgba(168,131,74,0.18));cursor:pointer;text-decoration:none;transition:background .15s}
.search-result-item:last-child{border-bottom:none}
.search-result-item:hover .sri-name{color:var(--gold,#A8834A)}
.sri-icon{width:40px;height:40px;background:var(--warm,#EDE8DF);display:flex;align-items:center;justify-content:center;font-size:16px;color:var(--gold,#A8834A);opacity:.7;flex-shrink:0}
.sri-info{flex:1}
.sri-name{font-family:'Cormorant Garamond',serif;font-size:15px;color:var(--ink,#18160F);transition:color .2s}
.sri-cat{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted,#8A8278);margin-top:2px}
.sri-price{font-size:13px;font-weight:500;color:var(--ink,#18160F)}
.search-no-result{font-size:13px;color:var(--muted,#8A8278);padding:18px 0;text-align:center}
</style>

<nav class="navbar" id="navbar">
  <div class="nav-inner">
    <a href="index.jsp" class="logo">LUMIERE<em>.</em></a>
    <div class="nav-links">
      <a href="index.jsp"                   class="nav-link<%= activePage.equals("home")       ? " active" : "" %>">New In</a>
      <a href="categories.jsp"              class="nav-link<%= activePage.equals("categories") ? " active" : "" %>">Collections</a>
      <a href="product.jsp?cat=rings"       class="nav-link<%= activePage.equals("rings")      ? " active" : "" %>">Rings</a>
      <a href="product.jsp?cat=necklaces"   class="nav-link<%= activePage.equals("necklaces")  ? " active" : "" %>">Necklaces</a>
      <a href="product.jsp?cat=bracelets"   class="nav-link<%= activePage.equals("bracelets")  ? " active" : "" %>">Bracelets</a>
      <a href="product.jsp?cat=earrings"    class="nav-link<%= activePage.equals("earrings")   ? " active" : "" %>">Earrings</a>
    </div>
    <div class="nav-right">
      <a href="#" class="nav-icon" id="searchToggle" title="Search" onclick="openSearch(event)">
        <i class="fas fa-search"></i>
      </a>
      <a href="wishlist.jsp" class="nav-icon<%= activePage.equals("wishlist") ? " active" : "" %>" title="Wishlist">
        <i class="<%= activePage.equals("wishlist") ? "fas" : "far" %> fa-heart"></i>
        <span class="icon-badge" id="navWishBadge">0</span>
      </a>
      <a href="addtobag.jsp" class="nav-icon<%= activePage.equals("cart") ? " active" : "" %>" title="Bag">
        <i class="fas fa-shopping-bag"></i>
        <span class="icon-badge" id="navCartBadge">0</span>
      </a>

      <div class="nav-auth">
        <% if (isLoggedIn) { %>
          <div class="nav-user">
            <i class="fas fa-user-circle" style="font-size:20px;color:var(--gold,#A8834A);"></i>
            <span class="nav-user-name">Hi, <em><%= firstName %></em> <i class="fas fa-chevron-down" style="font-size:8px;color:var(--muted,#8A8278);"></i></span>
            <div class="nav-user-dropdown">
              <div class="nav-user-dropdown user-info">
                <div class="user-info-name"><%= loggedInUser %></div>
                <div class="user-info-email"><%= session.getAttribute("userEmail") %></div>
              </div>
              <a href="edit-profile.jsp"><i class="fas fa-user-edit" style="margin-right:10px;color:var(--gold,#A8834A);width:14px;"></i>Edit Profile</a>
              <a href="change-password.jsp"><i class="fas fa-lock" style="margin-right:10px;color:var(--gold,#A8834A);width:14px;"></i>Change Password</a>
              <form action="LogoutServlet" method="post" style="margin:0;padding:0;">
                <button type="submit" class="logout-btn"><i class="fas fa-sign-out-alt" style="margin-right:10px;width:14px;"></i>Logout</button>
              </form>
            </div>
          </div>
        <% } else { %>
          <a href="login.jsp"    class="nav-auth-link">Login</a>
          <a href="register.jsp" class="nav-auth-btn">Register</a>
        <% } %>
      </div>
    </div>
    <button class="nav-hamburger" id="navHamburger" aria-label="Open menu">
      <span></span><span></span><span></span>
    </button>
  </div>

  <!-- MOBILE DRAWER -->
  <div class="nav-drawer" id="navDrawer">
    <a href="index.jsp"                 class="drawer-link<%= activePage.equals("home")       ? " active" : "" %>">New In</a>
    <a href="categories.jsp"            class="drawer-link<%= activePage.equals("categories") ? " active" : "" %>">Collections</a>
    <a href="product.jsp?cat=rings"     class="drawer-link<%= activePage.equals("rings")      ? " active" : "" %>">Rings</a>
    <a href="product.jsp?cat=necklaces" class="drawer-link<%= activePage.equals("necklaces")  ? " active" : "" %>">Necklaces</a>
    <a href="product.jsp?cat=bracelets" class="drawer-link<%= activePage.equals("bracelets")  ? " active" : "" %>">Bracelets</a>
    <a href="product.jsp?cat=earrings"  class="drawer-link<%= activePage.equals("earrings")   ? " active" : "" %>">Earrings</a>
    <a href="wishlist.jsp"              class="drawer-link<%= activePage.equals("wishlist")    ? " active" : "" %>">
      <i class="far fa-heart" style="margin-right:8px"></i>Wishlist
      <span id="drawerWishCount" style="margin-left:4px;font-size:11px;color:var(--gold)"></span>
    </a>
    <a href="addtobag.jsp"              class="drawer-link<%= activePage.equals("cart")        ? " active" : "" %>">
      <i class="fas fa-shopping-bag" style="margin-right:8px"></i>My Bag
      <span id="drawerCartCount" style="margin-left:4px;font-size:11px;color:var(--gold)"></span>
    </a>
    <div class="drawer-auth">
      <% if (isLoggedIn) { %>
        <a href="edit-profile.jsp"     class="drawer-auth-link"><i class="fas fa-user-edit" style="margin-right:6px;"></i>Edit Profile</a>
        <a href="change-password.jsp"  class="drawer-auth-link"><i class="fas fa-lock" style="margin-right:6px;"></i>Change Password</a>
        <form action="LogoutServlet" method="post" style="margin:0;">
          <button type="submit" class="drawer-auth-btn" style="border:none;cursor:pointer;font-family:inherit;">Logout</button>
        </form>
      <% } else { %>
        <a href="login.jsp"    class="drawer-auth-link">Login</a>
        <a href="register.jsp" class="drawer-auth-btn">Register</a>
      <% } %>
    </div>
  </div>
</nav>

<!-- SEARCH OVERLAY -->
<div class="search-overlay" id="searchOverlay" onclick="closeSearchOnBackdrop(event)">
  <div class="search-box">
    <div class="search-inner">
      <div class="search-row">
        <i class="fas fa-search"></i>
        <input class="search-input" id="searchInput" type="text" placeholder="Search jewellery, collections..." autocomplete="off">
        <button class="search-close" onclick="closeSearch()"><i class="fas fa-times"></i></button>
      </div>
      <div id="searchSuggestions">
        <div class="search-hints">Popular searches</div>
        <div class="search-tags">
          <button class="search-tag" onclick="doSearch('Diamond Ring')">Diamond Ring</button>
          <button class="search-tag" onclick="doSearch('Gold Necklace')">Gold Necklace</button>
          <button class="search-tag" onclick="doSearch('Earrings')">Earrings</button>
          <button class="search-tag" onclick="doSearch('Bracelet')">Bracelet</button>
          <button class="search-tag" onclick="doSearch('Solitaire')">Solitaire</button>
        </div>
      </div>
      <div class="search-results" id="searchResults"></div>
    </div>
  </div>
</div>

<!-- TOAST -->
<div class="nav-toast" id="navToast">
  <i class="fas fa-check-circle"></i>
  <span id="navToastMsg"></span>
</div>

<script>
(function(){
  function getCartCount(){
    try{ return JSON.parse(localStorage.getItem('lumiere_cart')||'[]').reduce(function(s,i){return s+(i.qty||1);},0); }
    catch(e){ return 0; }
  }
  function getWishCount(){
    try{ return JSON.parse(localStorage.getItem('lumiere_wish')||'[]').length; }
    catch(e){ return 0; }
  }
  function refreshNavBadges(){
    var cc=getCartCount(), wc=getWishCount();
    var cb=document.getElementById('navCartBadge');
    var wb=document.getElementById('navWishBadge');
    if(cb){ cb.textContent=cc; cb.style.display=cc>0?'flex':'none'; }
    if(wb){ wb.textContent=wc; wb.style.display=wc>0?'flex':'none'; }
    var dc=document.getElementById('drawerCartCount');
    var dw=document.getElementById('drawerWishCount');
    if(dc) dc.textContent=cc>0?'('+cc+')':'';
    if(dw) dw.textContent=wc>0?'('+wc+')':'';
  }
  document.addEventListener('DOMContentLoaded', refreshNavBadges);
  window.addEventListener('storage', refreshNavBadges);
  window.refreshNavBadges = refreshNavBadges;

  window.addEventListener('scroll',function(){
    var nb=document.getElementById('navbar');
    if(nb) nb.style.boxShadow=window.scrollY>20?'0 2px 20px rgba(24,22,15,.07)':'none';
  });

  document.addEventListener('DOMContentLoaded',function(){
    var btn=document.getElementById('navHamburger');
    var drawer=document.getElementById('navDrawer');
    if(btn&&drawer){
      btn.addEventListener('click',function(){
        var open=drawer.classList.toggle('open');
        btn.classList.toggle('open',open);
      });
    }
    <% if (loginSuccess != null) { %>
    showNavToast('<%= loginSuccess.replace("'","\\'") %>');
    <% } %>
  });

  function showNavToast(msg){
    var t=document.getElementById('navToast');
    var m=document.getElementById('navToastMsg');
    if(!t||!m) return;
    m.textContent=msg;
    t.classList.add('on');
    setTimeout(function(){ t.classList.remove('on'); },3500);
  }
  window.showNavToast=showNavToast;
})();

var LUMIERE_PRODUCTS=[
  {name:'Eclat Solitaire Diamond Ring',cat:'Rings',price:42500,icon:'fas fa-ring',url:'product.jsp?cat=rings'},
  {name:'Lumiere Halo Diamond Ring',cat:'Rings',price:67000,icon:'fas fa-ring',url:'product.jsp?cat=rings'},
  {name:'Pave Band Ring',cat:'Rings',price:28000,icon:'fas fa-ring',url:'product.jsp?cat=rings'},
  {name:'Lumiere Diamond Pendant',cat:'Necklaces',price:52000,icon:'fas fa-gem',url:'product.jsp?cat=necklaces'},
  {name:'Gold Chain Necklace',cat:'Necklaces',price:34000,icon:'fas fa-gem',url:'product.jsp?cat=necklaces'},
  {name:'Diamond Riviere Necklace',cat:'Necklaces',price:88000,icon:'fas fa-gem',url:'product.jsp?cat=necklaces'},
  {name:'Solitaire Diamond Studs',cat:'Earrings',price:38000,icon:'fas fa-star',url:'product.jsp?cat=earrings'},
  {name:'Gold Hoop Earrings',cat:'Earrings',price:22000,icon:'fas fa-star',url:'product.jsp?cat=earrings'},
  {name:'Diamond Drop Earrings',cat:'Earrings',price:54000,icon:'fas fa-star',url:'product.jsp?cat=earrings'},
  {name:'Diamond Tennis Bracelet',cat:'Bracelets',price:46000,icon:'fas fa-circle-notch',url:'product.jsp?cat=bracelets'},
  {name:'Gold Bangle',cat:'Bracelets',price:19000,icon:'fas fa-circle-notch',url:'product.jsp?cat=bracelets'},
  {name:'Pearl Strand Bracelet',cat:'Bracelets',price:31000,icon:'fas fa-circle-notch',url:'product.jsp?cat=bracelets'},
];
function fmtINR(n){ return '\u20B9'+n.toLocaleString('en-IN'); }
function openSearch(e){
  if(e) e.preventDefault();
  document.getElementById('searchOverlay').classList.add('open');
  setTimeout(function(){ document.getElementById('searchInput').focus(); },280);
  document.body.style.overflow='hidden';
  document.getElementById('searchResults').innerHTML='';
  document.getElementById('searchSuggestions').style.display='block';
}
function closeSearch(){
  document.getElementById('searchOverlay').classList.remove('open');
  document.body.style.overflow='';
  document.getElementById('searchInput').value='';
  document.getElementById('searchResults').innerHTML='';
  document.getElementById('searchSuggestions').style.display='block';
}
function closeSearchOnBackdrop(e){
  if(e.target===document.getElementById('searchOverlay')) closeSearch();
}
function doSearch(query){
  var input=document.getElementById('searchInput');
  input.value=query;
  input.dispatchEvent(new Event('input'));
  input.focus();
}
document.addEventListener('DOMContentLoaded',function(){
  var input=document.getElementById('searchInput');
  if(!input) return;
  input.addEventListener('input',function(){
    var q=this.value.trim().toLowerCase();
    var results=document.getElementById('searchResults');
    var suggestions=document.getElementById('searchSuggestions');
    if(q.length===0){ results.innerHTML=''; suggestions.style.display='block'; return; }
    suggestions.style.display='none';
    var matches=LUMIERE_PRODUCTS.filter(function(p){
      return p.name.toLowerCase().indexOf(q)>-1||p.cat.toLowerCase().indexOf(q)>-1;
    });
    if(matches.length===0){
      results.innerHTML='<div class="search-no-result">No pieces found for "<strong>'+q+'</strong>"</div>';
      return;
    }
    var html='';
    matches.forEach(function(p){
      html+='<a class="search-result-item" href="'+p.url+'" onclick="closeSearch()">'
          +'<div class="sri-icon"><i class="'+p.icon+'"></i></div>'
          +'<div class="sri-info"><div class="sri-name">'+p.name+'</div><div class="sri-cat">'+p.cat+'</div></div>'
          +'<div class="sri-price">'+fmtINR(p.price)+'</div>'
          +'</a>';
    });
    results.innerHTML=html;
  });
  document.addEventListener('keydown',function(e){ if(e.key==='Escape') closeSearch(); });
});
</script>

<% } %>
