<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Size Guide — LUMIÈRE</title>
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

/* NAV */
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

/* BREADCRUMB */
.wrap{max-width:1100px;margin:0 auto;padding:0 32px}
.breadcrumb{padding:18px 0 0;font-size:11px;color:var(--muted)}
.breadcrumb a{color:var(--muted);text-decoration:none}
.breadcrumb a:hover{color:var(--gold)}
.page-header{padding:14px 0 36px;border-bottom:1px solid var(--border)}
.page-title{font-family:'Cormorant Garamond',serif;font-size:clamp(30px,4vw,44px);font-weight:300;color:var(--ink)}
.page-title em{font-style:italic;color:var(--gold)}
.page-sub{font-size:12px;color:var(--muted);margin-top:8px;letter-spacing:.5px;line-height:1.8;max-width:560px}

/* TAB NAV */
.tab-nav{display:flex;gap:0;border-bottom:1px solid var(--border);margin:36px 0 0;overflow-x:auto}
.tab-btn{background:none;border:none;border-bottom:2px solid transparent;padding:14px 28px;font-size:11px;letter-spacing:2px;text-transform:uppercase;color:var(--muted);cursor:pointer;font-family:inherit;white-space:nowrap;transition:all .2s;margin-bottom:-1px}
.tab-btn:hover{color:var(--ink)}
.tab-btn.active{color:var(--gold);border-bottom-color:var(--gold)}
.tab-icon{margin-right:7px;font-size:12px}

/* TAB PANELS */
.tab-panel{display:none;padding:40px 0 60px}
.tab-panel.active{display:block}

/* SECTION LAYOUT */
.guide-section{margin-bottom:52px}
.guide-section:last-child{margin-bottom:0}
.section-eyebrow{font-size:10px;letter-spacing:3px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:8px}
.section-heading{font-family:'Cormorant Garamond',serif;font-size:clamp(22px,2.5vw,30px);font-weight:300;color:var(--ink);margin-bottom:20px}
.section-heading em{font-style:italic;color:var(--gold)}

/* HOW TO MEASURE STEPS */
.steps-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:32px}
.step-card{background:var(--white);border:1px solid var(--border);padding:24px 20px;position:relative}
.step-num{font-family:'Cormorant Garamond',serif;font-size:36px;font-weight:300;color:var(--border);line-height:1;margin-bottom:10px}
.step-title{font-size:11px;letter-spacing:1.5px;text-transform:uppercase;color:var(--ink);font-weight:500;margin-bottom:8px}
.step-desc{font-size:12px;color:var(--muted);line-height:1.7}
.step-icon{font-size:20px;color:var(--gold);margin-bottom:12px}

/* TIPS BOX */
.tip-box{background:var(--warm);border:1px solid var(--border);border-left:3px solid var(--gold);padding:18px 22px;margin-bottom:32px}
.tip-box-title{font-size:10px;letter-spacing:2px;text-transform:uppercase;color:var(--gold);font-weight:500;margin-bottom:10px;display:flex;align-items:center;gap:8px}
.tip-box ul{padding-left:0;list-style:none}
.tip-box li{font-size:12px;color:var(--muted);line-height:1.8;padding-left:14px;position:relative}
.tip-box li::before{content:'✦';position:absolute;left:0;color:var(--gold);font-size:8px;top:4px}

/* SIZE TABLE */
.table-wrap{overflow-x:auto;margin-bottom:32px}
table{width:100%;border-collapse:collapse;font-size:12px}
thead tr{background:var(--ink)}
thead th{color:var(--white);font-size:10px;letter-spacing:1.5px;text-transform:uppercase;font-weight:500;padding:12px 16px;text-align:left;white-space:nowrap}
tbody tr{border-bottom:1px solid var(--border)}
tbody tr:nth-child(even){background:var(--white)}
tbody tr:hover{background:var(--warm)}
tbody td{padding:11px 16px;color:var(--ink);vertical-align:middle;white-space:nowrap}
tbody td:first-child{font-weight:500;color:var(--gold)}
.highlight-row{background:rgba(168,131,74,.07) !important}
.highlight-row td:first-child{color:var(--ink)}

/* RING SIZER INTERACTIVE */
.sizer-tool{background:var(--white);border:1px solid var(--border);padding:28px;margin-bottom:32px}
.sizer-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:6px}
.sizer-title{font-family:'Cormorant Garamond',serif;font-size:20px;font-weight:300;color:var(--ink);margin-bottom:20px}
.sizer-row{display:flex;align-items:center;gap:20px;flex-wrap:wrap}
.sizer-input-group{display:flex;flex-direction:column;gap:6px}
.sizer-input-group label{font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted)}
.sizer-input{background:var(--stone);border:1px solid var(--border);padding:10px 14px;font-size:13px;color:var(--ink);font-family:inherit;width:140px}
.sizer-unit{display:flex;gap:0}
.unit-btn{background:var(--stone);border:1px solid var(--border);padding:10px 16px;font-size:10px;letter-spacing:1px;text-transform:uppercase;color:var(--muted);cursor:pointer;font-family:inherit;transition:all .2s}
.unit-btn.active{background:var(--ink);color:var(--white);border-color:var(--ink)}
.sizer-result{background:var(--warm);border:1px solid var(--border);border-left:3px solid var(--gold);padding:14px 20px;min-width:220px}
.result-label{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--muted);margin-bottom:6px}
.result-value{font-family:'Cormorant Garamond',serif;font-size:28px;font-weight:300;color:var(--gold)}
.result-sub{font-size:11px;color:var(--muted);margin-top:3px}
.sizer-btn{background:var(--gold);color:var(--white);border:none;padding:11px 24px;font-size:10px;letter-spacing:2px;text-transform:uppercase;cursor:pointer;font-family:inherit;transition:background .2s;align-self:flex-end}
.sizer-btn:hover{background:var(--gold-lt)}

/* NECKLACE LENGTH VIZ */
.length-viz{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:32px}
.length-card{background:var(--white);border:1px solid var(--border);padding:22px 18px;text-align:center;cursor:pointer;transition:all .25s}
.length-card:hover,.length-card.active{border-color:var(--gold);background:var(--warm)}
.length-name{font-family:'Cormorant Garamond',serif;font-size:18px;font-weight:400;color:var(--ink);margin-bottom:4px}
.length-cm{font-size:10px;letter-spacing:1.5px;text-transform:uppercase;color:var(--gold);margin-bottom:10px}
.length-desc{font-size:11px;color:var(--muted);line-height:1.6}
.length-chain{display:flex;justify-content:center;margin-bottom:12px}
.chain-svg{transition:all .3s}

/* EARRING CHART */
.earring-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin-bottom:32px}
.earring-card{background:var(--white);border:1px solid var(--border);padding:20px 14px;text-align:center}
.earring-icon{font-size:28px;color:var(--gold);opacity:.7;margin-bottom:10px}
.earring-type{font-family:'Cormorant Garamond',serif;font-size:16px;font-weight:400;color:var(--ink);margin-bottom:4px}
.earring-detail{font-size:11px;color:var(--muted);line-height:1.6}

/* FOOTER */
.footer{background:#110e09;color:rgba(247,244,239,.45);padding:28px 32px;margin-top:0}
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
@media(max-width:768px){
  .nav-links,.nav-right .nav-icon,.nav-auth{display:none!important}
  .nav-hamburger{display:flex}
  .logo{font-size:19px;letter-spacing:4px}
  .wrap{padding:0 16px}
  .steps-grid{grid-template-columns:1fr}
  .length-viz{grid-template-columns:repeat(2,1fr)}
  .earring-grid{grid-template-columns:repeat(2,1fr)}
  .sizer-row{flex-direction:column;align-items:flex-start}
  .footer-row{flex-direction:column;text-align:center}
  .tab-btn{padding:12px 16px;font-size:10px}
}
</style>
</head>
<body>

<!-- NAV -->

<% request.setAttribute("activePage", "home"); %>
<%@ include file="navbar.jsp" %>

<div class="wrap">
  <div class="breadcrumb"><a href="lumiere-index.jsp">Home</a> / Size Guide</div>
  <div class="page-header">
    <h1 class="page-title">Size <em>Guide</em></h1>
    <p class="page-sub">Every piece of LUMIÈRE jewellery is crafted to sit perfectly. Use our guides below to find your ideal fit across rings, necklaces, bracelets, and earrings.</p>
  </div>

  <!-- TAB NAV -->
  <div class="tab-nav">
    <button class="tab-btn active" onclick="openTab(this,'rings')"><i class="fas fa-ring tab-icon"></i>Rings</button>
    <button class="tab-btn" onclick="openTab(this,'necklaces')"><i class="fas fa-gem tab-icon"></i>Necklaces</button>
    <button class="tab-btn" onclick="openTab(this,'bracelets')"><i class="fas fa-circle-notch tab-icon"></i>Bracelets</button>
    <button class="tab-btn" onclick="openTab(this,'earrings')"><i class="fas fa-star-of-david tab-icon"></i>Earrings</button>
  </div>

  <!-- ═══════════════ RINGS PANEL ═══════════════ -->
  <div class="tab-panel active" id="panel-rings">

    <!-- Interactive Sizer -->
    <div class="guide-section">
      <div class="section-eyebrow">Find Your Size</div>
      <div class="section-heading">Ring <em>Size Calculator</em></div>
      <div class="sizer-tool">
        <div class="sizer-label">Enter measurement</div>
        <div class="sizer-title">Circumference or Diameter → Indian Ring Size</div>
        <div class="sizer-row">
          <div class="sizer-input-group">
            <label>Measurement</label>
            <input class="sizer-input" type="number" id="ringInput" placeholder="e.g. 52" step="0.1" oninput="calcRing()">
          </div>
          <div class="sizer-input-group">
            <label>Type</label>
            <div class="sizer-unit">
              <button class="unit-btn active" id="typeCirc" onclick="setRingType('circ')">Circumference</button>
              <button class="unit-btn" id="typeDiam" onclick="setRingType('diam')">Diameter</button>
            </div>
          </div>
          <div class="sizer-input-group">
            <label>Unit</label>
            <div class="sizer-unit">
              <button class="unit-btn active" id="unitMM" onclick="setUnit('mm')">mm</button>
              <button class="unit-btn" id="unitIN" onclick="setUnit('in')">inch</button>
            </div>
          </div>
          <div class="sizer-result">
            <div class="result-label">Your Indian Size</div>
            <div class="result-value" id="ringResult">—</div>
            <div class="result-sub" id="ringResultSub">Enter a measurement above</div>
          </div>
        </div>
      </div>
    </div>

    <!-- How to measure -->
    <div class="guide-section">
      <div class="section-eyebrow">Step by Step</div>
      <div class="section-heading">How to <em>Measure</em></div>
      <div class="steps-grid">
        <div class="step-card">
          <div class="step-num">01</div>
          <i class="fas fa-cut step-icon"></i>
          <div class="step-title">Cut a strip of paper</div>
          <div class="step-desc">Cut a thin strip of paper or string approximately 10 cm long. Make sure it is flexible enough to wrap around your finger.</div>
        </div>
        <div class="step-card">
          <div class="step-num">02</div>
          <i class="fas fa-hand-paper step-icon"></i>
          <div class="step-title">Wrap around your finger</div>
          <div class="step-desc">Wrap it snugly around the base of the finger you intend to wear the ring on. Mark where the strip meets — this is your circumference.</div>
        </div>
        <div class="step-card">
          <div class="step-num">03</div>
          <i class="fas fa-ruler step-icon"></i>
          <div class="step-title">Measure & use the tool</div>
          <div class="step-desc">Measure the marked length in millimetres. Enter it in the calculator above to get your Indian ring size instantly.</div>
        </div>
      </div>
      <div class="tip-box">
        <div class="tip-box-title"><i class="fas fa-lightbulb"></i> Pro Tips for Accuracy</div>
        <ul>
          <li>Measure at the end of the day — fingers tend to swell slightly by evening.</li>
          <li>Knuckles wider than the base? Size to your knuckle for comfort.</li>
          <li>Avoid measuring when fingers are cold or swollen.</li>
          <li>Wide bands (>6 mm) should be sized one step up.</li>
        </ul>
      </div>
    </div>

    <!-- Size Chart -->
    <div class="guide-section">
      <div class="section-eyebrow">Reference Chart</div>
      <div class="section-heading">Ring <em>Size Chart</em></div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Indian Size</th>
              <th>Circumference (mm)</th>
              <th>Diameter (mm)</th>
              <th>US / Canada</th>
              <th>UK / Australia</th>
              <th>Europe</th>
            </tr>
          </thead>
          <tbody>
            <tr><td>1</td><td>40.8</td><td>13.0</td><td>1</td><td>B</td><td>41</td></tr>
            <tr><td>2</td><td>42.0</td><td>13.4</td><td>1½</td><td>C</td><td>42</td></tr>
            <tr><td>3</td><td>43.2</td><td>13.8</td><td>2</td><td>D</td><td>43</td></tr>
            <tr><td>4</td><td>44.4</td><td>14.1</td><td>2½</td><td>E</td><td>44</td></tr>
            <tr><td>5</td><td>45.6</td><td>14.5</td><td>3</td><td>F</td><td>46</td></tr>
            <tr><td>6</td><td>46.8</td><td>14.9</td><td>3½</td><td>G</td><td>47</td></tr>
            <tr><td>7</td><td>48.0</td><td>15.3</td><td>4</td><td>H</td><td>48</td></tr>
            <tr class="highlight-row"><td>8</td><td>49.3</td><td>15.7</td><td>4¾</td><td>I</td><td>49</td></tr>
            <tr class="highlight-row"><td>9</td><td>50.6</td><td>16.1</td><td>5¼</td><td>J½</td><td>51</td></tr>
            <tr class="highlight-row"><td>10</td><td>51.9</td><td>16.5</td><td>5¾</td><td>K½</td><td>52</td></tr>
            <tr class="highlight-row"><td>11</td><td>53.1</td><td>16.9</td><td>6¼</td><td>L½</td><td>53</td></tr>
            <tr class="highlight-row"><td>12</td><td>54.4</td><td>17.3</td><td>6¾</td><td>M½</td><td>54</td></tr>
            <tr><td>13</td><td>55.7</td><td>17.7</td><td>7¼</td><td>N½</td><td>56</td></tr>
            <tr><td>14</td><td>57.0</td><td>18.1</td><td>7¾</td><td>O½</td><td>57</td></tr>
            <tr><td>15</td><td>58.3</td><td>18.6</td><td>8¼</td><td>P½</td><td>58</td></tr>
            <tr><td>16</td><td>59.5</td><td>18.9</td><td>8¾</td><td>Q½</td><td>59</td></tr>
            <tr><td>17</td><td>60.8</td><td>19.4</td><td>9¼</td><td>R½</td><td>61</td></tr>
            <tr><td>18</td><td>62.1</td><td>19.8</td><td>9¾</td><td>S½</td><td>62</td></tr>
            <tr><td>19</td><td>63.4</td><td>20.2</td><td>10¼</td><td>T½</td><td>63</td></tr>
            <tr><td>20</td><td>64.6</td><td>20.6</td><td>10¾</td><td>U½</td><td>65</td></tr>
          </tbody>
        </table>
      </div>
      <p style="font-size:11px;color:var(--muted)">* Highlighted rows (8–12) are the most common Indian women's sizes.</p>
    </div>
  </div>

  <!-- ═══════════════ NECKLACES PANEL ═══════════════ -->
  <div class="tab-panel" id="panel-necklaces">

    <div class="guide-section">
      <div class="section-eyebrow">Length Guide</div>
      <div class="section-heading">Necklace <em>Lengths</em></div>
      <div class="length-viz">
        <div class="length-card active" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="60" viewBox="0 0 60 60"><circle cx="30" cy="30" r="14" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="30" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Choker</div>
          <div class="length-cm">35 – 40 cm</div>
          <div class="length-desc">Sits snugly at the base of the neck. Ideal for off-shoulder and V-neck outfits.</div>
        </div>
        <div class="length-card" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="70" viewBox="0 0 60 70"><circle cx="30" cy="20" r="18" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="48" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Princess</div>
          <div class="length-cm">43 – 48 cm</div>
          <div class="length-desc">The most popular length. Falls just below the collarbone. Suits nearly any neckline.</div>
        </div>
        <div class="length-card" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="80" viewBox="0 0 60 80"><circle cx="30" cy="22" r="20" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="58" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Matinee</div>
          <div class="length-cm">50 – 60 cm</div>
          <div class="length-desc">Rests between bust and navel. Perfect for pendants and layered looks.</div>
        </div>
        <div class="length-card" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="88" viewBox="0 0 60 88"><circle cx="30" cy="24" r="22" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="66" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Opera</div>
          <div class="length-cm">70 – 86 cm</div>
          <div class="length-desc">Falls below the bust. Can be worn single or doubled up for a layered effect.</div>
        </div>
        <div class="length-card" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="96" viewBox="0 0 60 96"><circle cx="30" cy="26" r="24" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="74" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Rope</div>
          <div class="length-cm">90 cm+</div>
          <div class="length-desc">The longest style. Versatile — wrap, knot, or layer for dramatic styling.</div>
        </div>
        <div class="length-card" onclick="selectLength(this)">
          <div class="length-chain">
            <svg width="60" height="54" viewBox="0 0 60 54"><circle cx="30" cy="18" r="12" fill="none" stroke="#A8834A" stroke-width="1.5" stroke-dasharray="4 3"/><circle cx="30" cy="40" r="3" fill="#A8834A"/></svg>
          </div>
          <div class="length-name">Collar</div>
          <div class="length-cm">30 – 35 cm</div>
          <div class="length-desc">Shortest length, sits at the throat. Bold and statement-making.</div>
        </div>
      </div>
    </div>

    <!-- Necklace Size Table -->
    <div class="guide-section">
      <div class="section-eyebrow">Reference Chart</div>
      <div class="section-heading">Length <em>Comparison</em></div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Style Name</th>
              <th>Length (cm)</th>
              <th>Length (inches)</th>
              <th>Sits At</th>
              <th>Best For</th>
            </tr>
          </thead>
          <tbody>
            <tr><td>Collar</td><td>30 – 35 cm</td><td>12 – 14"</td><td>Throat</td><td>Crew necks, high necks</td></tr>
            <tr><td>Choker</td><td>35 – 40 cm</td><td>14 – 16"</td><td>Base of neck</td><td>Off-shoulder, V-necks</td></tr>
            <tr class="highlight-row"><td>Princess</td><td>43 – 48 cm</td><td>17 – 19"</td><td>Below collarbone</td><td>All necklines (most popular)</td></tr>
            <tr><td>Matinee</td><td>50 – 60 cm</td><td>20 – 24"</td><td>Between bust & navel</td><td>Casual & business wear</td></tr>
            <tr><td>Opera</td><td>70 – 86 cm</td><td>28 – 34"</td><td>Below bust</td><td>Evening gowns, layering</td></tr>
            <tr><td>Rope</td><td>90 cm+</td><td>36"+</td><td>Below waist</td><td>Statement, knotting, wrapping</td></tr>
          </tbody>
        </table>
      </div>
      <div class="tip-box">
        <div class="tip-box-title"><i class="fas fa-lightbulb"></i> Styling Tips</div>
        <ul>
          <li>For sarees and ethnic wear, a Princess or Matinee length pendant sits beautifully on the blouse.</li>
          <li>Layer a Choker with a Princess length for a modern, editorial look.</li>
          <li>Rope-length chains can be knotted at the chest for a vintage feel.</li>
          <li>Measure with a tape around your neck and add 5–10 cm for your preferred drop.</li>
        </ul>
      </div>
    </div>
  </div>

  <!-- ═══════════════ BRACELETS PANEL ═══════════════ -->
  <div class="tab-panel" id="panel-bracelets">

    <div class="guide-section">
      <div class="section-eyebrow">Find Your Fit</div>
      <div class="section-heading">Bracelet <em>Size Calculator</em></div>
      <div class="sizer-tool">
        <div class="sizer-label">Wrist circumference</div>
        <div class="sizer-title">Measure → Find Your Bracelet Size</div>
        <div class="sizer-row">
          <div class="sizer-input-group">
            <label>Wrist size (mm)</label>
            <input class="sizer-input" type="number" id="wristInput" placeholder="e.g. 155" step="1" oninput="calcBracelet()">
          </div>
          <div class="sizer-input-group">
            <label>Fit preference</label>
            <div class="sizer-unit">
              <button class="unit-btn active" id="fitSnug" onclick="setBraceletFit('snug')">Snug</button>
              <button class="unit-btn" id="fitComfort" onclick="setBraceletFit('comfort')">Comfort</button>
              <button class="unit-btn" id="fitLoose" onclick="setBraceletFit('loose')">Loose</button>
            </div>
          </div>
          <div class="sizer-result">
            <div class="result-label">Recommended Size</div>
            <div class="result-value" id="braceletResult">—</div>
            <div class="result-sub" id="braceletResultSub">Enter wrist size above</div>
          </div>
        </div>
      </div>
    </div>

    <div class="guide-section">
      <div class="section-eyebrow">Step by Step</div>
      <div class="section-heading">How to <em>Measure</em></div>
      <div class="steps-grid">
        <div class="step-card">
          <div class="step-num">01</div>
          <i class="fas fa-tape step-icon"></i>
          <div class="step-title">Use a tape measure</div>
          <div class="step-desc">Wrap a soft measuring tape snugly around your wrist, just below the wrist bone. Note the measurement in millimetres.</div>
        </div>
        <div class="step-card">
          <div class="step-num">02</div>
          <i class="fas fa-sliders-h step-icon"></i>
          <div class="step-title">Choose your fit</div>
          <div class="step-desc">Snug (0–10 mm ease) for bangles; Comfort (10–15 mm) for everyday bracelets; Loose (15–25 mm) for charm and layered styles.</div>
        </div>
        <div class="step-card">
          <div class="step-num">03</div>
          <i class="fas fa-check-circle step-icon"></i>
          <div class="step-title">Add ease & select</div>
          <div class="step-desc">Add your preferred ease to your wrist measurement. Use the calculator above or the chart below to find your size.</div>
        </div>
      </div>
      <div class="tip-box">
        <div class="tip-box-title"><i class="fas fa-lightbulb"></i> Tips for a Perfect Fit</div>
        <ul>
          <li>Bangles should slide over the widest part of the hand — not just the wrist.</li>
          <li>Tennis bracelets should lie flat and move freely without turning upside down.</li>
          <li>For layering 2–3 bracelets, go one size up for each layer.</li>
          <li>If between sizes, size up for comfort.</li>
        </ul>
      </div>
    </div>

    <div class="guide-section">
      <div class="section-eyebrow">Reference Chart</div>
      <div class="section-heading">Bracelet <em>Size Chart</em></div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Size Label</th>
              <th>Bracelet Length (cm)</th>
              <th>Wrist Size (mm)</th>
              <th>Fit Type</th>
              <th>Best For</th>
            </tr>
          </thead>
          <tbody>
            <tr><td>XS</td><td>15.5 cm</td><td>130 – 145</td><td>Snug to Comfort</td><td>Petite wrists, bangles</td></tr>
            <tr class="highlight-row"><td>S</td><td>16.5 cm</td><td>145 – 155</td><td>Comfort</td><td>Slim wrists, tennis styles</td></tr>
            <tr class="highlight-row"><td>M</td><td>17.5 cm</td><td>155 – 165</td><td>Comfort</td><td>Average women's size</td></tr>
            <tr class="highlight-row"><td>L</td><td>18.5 cm</td><td>165 – 175</td><td>Comfort to Loose</td><td>Average men's / large women's</td></tr>
            <tr><td>XL</td><td>19.5 cm</td><td>175 – 190</td><td>Comfort</td><td>Men's average</td></tr>
            <tr><td>XXL</td><td>21.0 cm</td><td>190+</td><td>Comfort</td><td>Large wrists</td></tr>
          </tbody>
        </table>
      </div>
      <p style="font-size:11px;color:var(--muted)">* Highlighted rows (S–L) cover most women's wrist sizes.</p>
    </div>
  </div>

  <!-- ═══════════════ EARRINGS PANEL ═══════════════ -->
  <div class="tab-panel" id="panel-earrings">

    <div class="guide-section">
      <div class="section-eyebrow">Style Overview</div>
      <div class="section-heading">Earring <em>Types & Sizes</em></div>
      <div class="earring-grid">
        <div class="earring-card">
          <div class="earring-icon"><i class="fas fa-circle"></i></div>
          <div class="earring-type">Studs</div>
          <div class="earring-detail">3 – 10 mm diameter. Sit flush against the earlobe. Ideal for everyday wear and second piercings.</div>
        </div>
        <div class="earring-card">
          <div class="earring-icon"><i class="fas fa-adjust"></i></div>
          <div class="earring-type">Hoops</div>
          <div class="earring-detail">10 – 60 mm diameter. Small hoops (10–20 mm) are subtle; large hoops (40–60 mm) are statement pieces.</div>
        </div>
        <div class="earring-card">
          <div class="earring-icon"><i class="fas fa-long-arrow-alt-down"></i></div>
          <div class="earring-type">Drop / Dangles</div>
          <div class="earring-detail">20 – 50 mm drop length. Falls below the earlobe. Choose based on the distance from ear to shoulder.</div>
        </div>
        <div class="earring-card">
          <div class="earring-icon"><i class="fas fa-sort-amount-down-alt"></i></div>
          <div class="earring-type">Chandelier</div>
          <div class="earring-detail">50 – 100 mm drop. Elaborate multi-tier design. Best for formal occasions and ethnic wear.</div>
        </div>
      </div>
    </div>

    <div class="guide-section">
      <div class="section-eyebrow">Reference Chart</div>
      <div class="section-heading">Size <em>Reference</em> by Style</div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Earring Type</th>
              <th>Size Range</th>
              <th>Suitable Face Shape</th>
              <th>Occasion</th>
              <th>Piercing Required</th>
            </tr>
          </thead>
          <tbody>
            <tr><td>Studs — Mini</td><td>3 – 5 mm</td><td>All</td><td>Everyday, office</td><td>Single lobe</td></tr>
            <tr><td>Studs — Standard</td><td>6 – 8 mm</td><td>All</td><td>Daily, casual</td><td>Single lobe</td></tr>
            <tr><td>Studs — Statement</td><td>9 – 12 mm</td><td>Oval, round</td><td>Evening, events</td><td>Single lobe</td></tr>
            <tr class="highlight-row"><td>Hoops — Huggies</td><td>10 – 16 mm</td><td>All</td><td>Everyday favourite</td><td>Single lobe</td></tr>
            <tr class="highlight-row"><td>Hoops — Medium</td><td>20 – 35 mm</td><td>Oval, heart</td><td>Casual, brunch</td><td>Single lobe</td></tr>
            <tr><td>Hoops — Large</td><td>40 – 60 mm</td><td>Oval, long</td><td>Statement, evening</td><td>Single lobe</td></tr>
            <tr><td>Drop — Short</td><td>15 – 25 mm</td><td>Round, square</td><td>Office, daily</td><td>Single lobe</td></tr>
            <tr><td>Drop — Long</td><td>30 – 50 mm</td><td>Round, heart</td><td>Evening, festive</td><td>Single lobe</td></tr>
            <tr><td>Chandelier</td><td>50 – 100 mm</td><td>Oval, long</td><td>Bridal, gala</td><td>Single lobe</td></tr>
          </tbody>
        </table>
      </div>

      <div class="tip-box">
        <div class="tip-box-title"><i class="fas fa-lightbulb"></i> Face Shape & Earring Guide</div>
        <ul>
          <li><strong style="color:var(--ink)">Oval face</strong> — the most versatile; nearly all styles work beautifully.</li>
          <li><strong style="color:var(--ink)">Round face</strong> — long drop and chandelier earrings add visual length.</li>
          <li><strong style="color:var(--ink)">Square face</strong> — hoops and soft curves soften angular jaw lines.</li>
          <li><strong style="color:var(--ink)">Heart face</strong> — wider drops and chandeliers balance a narrow chin.</li>
          <li><strong style="color:var(--ink)">Long face</strong> — stud and medium hoops keep proportions balanced.</li>
        </ul>
      </div>
    </div>

    <div class="guide-section">
      <div class="section-eyebrow">Backing Types</div>
      <div class="section-heading">Closure <em>Guide</em></div>
      <div class="steps-grid">
        <div class="step-card">
          <div class="step-num">A</div>
          <i class="fas fa-thumbtack step-icon"></i>
          <div class="step-title">Push Back (Butterfly)</div>
          <div class="step-desc">The most common backing for studs. A small butterfly clip slides onto the post. Secure and easy to use for everyday earrings.</div>
        </div>
        <div class="step-card">
          <div class="step-num">B</div>
          <i class="fas fa-lock step-icon"></i>
          <div class="step-title">Screw Back</div>
          <div class="step-desc">The post threads into the backing. Recommended for diamond and precious-stone studs — most secure option for valuable pieces.</div>
        </div>
        <div class="step-card">
          <div class="step-num">C</div>
          <i class="fas fa-link step-icon"></i>
          <div class="step-title">Lever Back / Hook</div>
          <div class="step-desc">Common on drop and dangle earrings. A hinged lever closes behind the ear. Comfortable for long wear throughout the day.</div>
        </div>
      </div>
    </div>
  </div><!-- end earrings panel -->

</div><!-- end .wrap -->

<!-- FOOTER -->
<footer class="footer">
  <div class="footer-row">
    <a href="lumiere-index.jsp" class="footer-logo">LUMIÈRE<em>.</em></a>
    <div class="footer-links">
      <a href="#">About</a>
      <a href="size-guide.jsp">Size Guide</a>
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
document.getElementById('navHamburger').addEventListener('click',function(){this.classList.toggle('open');document.getElementById('navDrawer').classList.toggle('open')});
function toast(msg){const t=document.getElementById('toastEl');document.getElementById('toastMsg').textContent=msg;t.classList.add('on');setTimeout(()=>t.classList.remove('on'),2600)}

/* ── TABS ── */
function openTab(btn,id){
  document.querySelectorAll('.tab-btn').forEach(b=>b.classList.remove('active'));
  document.querySelectorAll('.tab-panel').forEach(p=>p.classList.remove('active'));
  btn.classList.add('active');
  document.getElementById('panel-'+id).classList.add('active');
}

/* ── RING CALCULATOR ── */
let ringType='circ', ringUnit='mm';
function setRingType(t){
  ringType=t;
  document.getElementById('typeCirc').classList.toggle('active',t==='circ');
  document.getElementById('typeDiam').classList.toggle('active',t==='diam');
  calcRing();
}
function setUnit(u){
  ringUnit=u;
  document.getElementById('unitMM').classList.toggle('active',u==='mm');
  document.getElementById('unitIN').classList.toggle('active',u==='in');
  calcRing();
}
function calcRing(){
  let val=parseFloat(document.getElementById('ringInput').value);
  if(isNaN(val)||val<=0){document.getElementById('ringResult').textContent='—';document.getElementById('ringResultSub').textContent='Enter a measurement above';return;}
  if(ringUnit==='in') val=val*25.4;
  let circ=ringType==='diam'?val*Math.PI:val;
  // Indian size approx: size = (circ - 40.8)/1.2 + 1
  let size=Math.round((circ-40.8)/1.2+1);
  size=Math.max(1,Math.min(25,size));
  const d=(circ/Math.PI).toFixed(1);
  document.getElementById('ringResult').textContent='Size '+size;
  document.getElementById('ringResultSub').textContent='Ø '+d+' mm · Circumference '+circ.toFixed(1)+' mm';
}

/* ── BRACELET CALCULATOR ── */
let braceletFit='snug';
const fitEase={snug:5,comfort:13,loose:20};
function setBraceletFit(f){
  braceletFit=f;
  ['snug','comfort','loose'].forEach(k=>document.getElementById('fit'+k.charAt(0).toUpperCase()+k.slice(1)).classList.toggle('active',k===f));
  calcBracelet();
}
function calcBracelet(){
  let wrist=parseFloat(document.getElementById('wristInput').value);
  if(isNaN(wrist)||wrist<=0){document.getElementById('braceletResult').textContent='—';document.getElementById('braceletResultSub').textContent='Enter wrist size above';return;}
  const total=wrist+fitEase[braceletFit];
  const cm=(total/10).toFixed(1);
  let label='M';
  if(total<155)label='XS';
  else if(total<165)label='S';
  else if(total<175)label='M';
  else if(total<185)label='L';
  else if(total<200)label='XL';
  else label='XXL';
  document.getElementById('braceletResult').textContent=label+' — '+cm+' cm';
  document.getElementById('braceletResultSub').textContent='Wrist '+wrist+' mm + '+fitEase[braceletFit]+' mm ease';
}

/* ── NECKLACE LENGTH CARDS ── */
function selectLength(card){
  document.querySelectorAll('.length-card').forEach(c=>c.classList.remove('active'));
  card.classList.add('active');
}

/* ── Check if navigated from index "Find My Size" ── */
window.addEventListener('DOMContentLoaded',()=>{
  const hash=window.location.hash;
  if(hash==='#rings')openTab(document.querySelectorAll('.tab-btn')[0],'rings');
  else if(hash==='#necklaces')openTab(document.querySelectorAll('.tab-btn')[1],'necklaces');
  else if(hash==='#bracelets')openTab(document.querySelectorAll('.tab-btn')[2],'bracelets');
  else if(hash==='#earrings')openTab(document.querySelectorAll('.tab-btn')[3],'earrings');
});
</script>
</body>
</html>
