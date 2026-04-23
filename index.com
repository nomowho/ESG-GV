<!DOCTYPE html>

<html lang="zh-TW">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bosco ESG Instagram 輪播</title>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Noto+Sans+TC:wght@400;700;900&family=Black+Han+Sans&display=swap');

- { margin: 0; padding: 0; box-sizing: border-box; }

body {
background: #111;
font-family: ‘Noto Sans TC’, sans-serif;
display: flex;
flex-direction: column;
align-items: center;
gap: 40px;
padding: 40px 20px;
}

h1 { color: #fff; font-size: 18px; letter-spacing: 2px; opacity: 0.5; margin-bottom: 10px; }

.slide-wrapper {
position: relative;
width: 1080px;
height: 1350px;
overflow: hidden;
border-radius: 4px;
box-shadow: 0 30px 80px rgba(0,0,0,0.6);
}

/* ============================
SLIDE 1 — OPENER
============================ */
.s1 {
background: #0a1628;
position: relative;
}

.s1 .bg-grid {
position: absolute; inset: 0;
background-image:
linear-gradient(rgba(0,200,150,0.06) 1px, transparent 1px),
linear-gradient(90deg, rgba(0,200,150,0.06) 1px, transparent 1px);
background-size: 60px 60px;
}

.s1 .glowing-circle {
position: absolute;
width: 700px; height: 700px;
border-radius: 50%;
background: radial-gradient(circle, rgba(0,230,140,0.18) 0%, transparent 65%);
top: 50%; left: 50%; transform: translate(-50%, -50%);
}

.s1 .top-bar {
position: absolute; top: 60px; left: 0; right: 0;
display: flex; justify-content: space-between; align-items: center;
padding: 0 70px;
}

.s1 .badge {
background: rgba(0,230,140,0.15);
border: 1px solid rgba(0,230,140,0.4);
color: #00e68c;
font-size: 22px; font-weight: 700;
padding: 10px 28px;
border-radius: 40px;
letter-spacing: 1px;
}

.s1 .slide-num {
color: rgba(255,255,255,0.25);
font-size: 20px; font-weight: 400;
}

.s1 .dog {
position: absolute;
font-size: 260px;
bottom: 360px; left: 50%;
transform: translateX(-50%);
line-height: 1;
filter: drop-shadow(0 0 60px rgba(0,230,140,0.3));
animation: float 4s ease-in-out infinite;
}

@keyframes float {
0%, 100% { transform: translateX(-50%) translateY(0); }
50% { transform: translateX(-50%) translateY(-18px); }
}

.s1 .headline {
position: absolute;
bottom: 200px; left: 0; right: 0;
text-align: center;
padding: 0 70px;
}

.s1 .headline .sub {
color: rgba(255,255,255,0.5);
font-size: 28px; letter-spacing: 4px;
margin-bottom: 20px;
text-transform: uppercase;
}

.s1 .headline .main {
color: #fff;
font-size: 80px; font-weight: 900;
line-height: 1;
letter-spacing: -2px;
}

.s1 .headline .main span {
color: #00e68c;
}

.s1 .headline .desc {
color: rgba(255,255,255,0.55);
font-size: 28px; font-weight: 400;
margin-top: 24px;
line-height: 1.6;
}

.s1 .bottom-tag {
position: absolute; bottom: 60px; left: 70px; right: 70px;
display: flex; justify-content: space-between; align-items: center;
}

.s1 .acct {
color: rgba(255,255,255,0.35);
font-size: 22px; letter-spacing: 2px;
}

.s1 .swipe-hint {
color: rgba(255,255,255,0.3);
font-size: 20px;
display: flex; align-items: center; gap: 8px;
}

/* ============================
SLIDE 2 — ESG TRENDS
============================ */
.s2 {
background: #f5f0e8;
position: relative;
}

.s2 .accent-bar {
position: absolute; top: 0; left: 0; right: 0;
height: 10px;
background: linear-gradient(90deg, #1a3a2a, #00c87a, #1a3a2a);
}

.s2 .top-badge {
position: absolute; top: 50px; left: 70px;
background: #1a3a2a;
color: #00e68c;
font-size: 20px; font-weight: 700;
padding: 8px 24px;
border-radius: 30px;
letter-spacing: 1px;
}

.s2 .slide-num {
position: absolute; top: 60px; right: 70px;
color: rgba(0,0,0,0.2);
font-size: 20px;
}

.s2 .dog-side {
position: absolute;
font-size: 180px;
right: 60px; top: 120px;
filter: drop-shadow(4px 8px 20px rgba(0,0,0,0.15));
}

.s2 .content {
position: absolute;
top: 160px; left: 70px;
width: 620px;
}

.s2 .content .eyebrow {
color: #00a060;
font-size: 22px; font-weight: 700;
letter-spacing: 3px;
margin-bottom: 20px;
}

.s2 .content .title {
font-size: 68px; font-weight: 900;
color: #1a1a1a;
line-height: 1.1;
margin-bottom: 40px;
}

.s2 .content .title span { color: #00a060; }

.s2 .cards-area {
position: absolute;
bottom: 160px; left: 70px; right: 70px;
display: flex; flex-direction: column; gap: 24px;
}

.s2 .card {
background: #fff;
border-radius: 16px;
padding: 32px 40px;
display: flex; align-items: center; gap: 28px;
box-shadow: 0 4px 24px rgba(0,0,0,0.07);
}

.s2 .card .icon {
font-size: 52px;
flex-shrink: 0;
}

.s2 .card .text .label {
font-size: 18px; color: #888; letter-spacing: 2px; margin-bottom: 6px;
}

.s2 .card .text .val {
font-size: 30px; font-weight: 900; color: #1a1a1a;
line-height: 1.2;
}

.s2 .bottom-tag {
position: absolute; bottom: 50px; left: 70px;
color: rgba(0,0,0,0.3); font-size: 20px;
}

/* ============================
SLIDE 3 — MEDIA POWER
============================ */
.s3 {
background: #0d0d0d;
position: relative;
}

.s3 .noise {
position: absolute; inset: 0;
background-image: url(“data:image/svg+xml,%3Csvg viewBox=‘0 0 200 200’ xmlns=‘http://www.w3.org/2000/svg’%3E%3Cfilter id=‘n’%3E%3CfeTurbulence type=‘fractalNoise’ baseFrequency=‘0.65’ numOctaves=‘3’ stitchTiles=‘stitch’/%3E%3C/filter%3E%3Crect width=‘100%25’ height=‘100%25’ filter=‘url(%23n)’ opacity=‘0.04’/%3E%3C/svg%3E”);
opacity: 0.4;
}

.s3 .big-num {
position: absolute;
top: 80px; left: 70px;
font-size: 200px; font-weight: 900;
color: rgba(255,255,255,0.04);
line-height: 1;
letter-spacing: -10px;
}

.s3 .slide-num {
position: absolute; top: 60px; right: 70px;
color: rgba(255,255,255,0.2); font-size: 20px;
}

.s3 .top-label {
position: absolute; top: 70px; left: 70px;
color: #ff6b35;
font-size: 22px; font-weight: 700; letter-spacing: 3px;
}

.s3 .dog-top {
position: absolute;
font-size: 170px;
top: 120px; right: 70px;
}

.s3 .headline {
position: absolute;
top: 310px; left: 70px; right: 70px;
}

.s3 .headline .main {
font-size: 78px; font-weight: 900;
color: #fff;
line-height: 1.05;
}

.s3 .headline .main em {
font-style: normal;
color: #ff6b35;
}

.s3 .stats-row {
position: absolute;
top: 680px; left: 70px; right: 70px;
display: flex; gap: 24px;
}

.s3 .stat-box {
flex: 1;
background: rgba(255,255,255,0.05);
border: 1px solid rgba(255,255,255,0.08);
border-radius: 16px;
padding: 32px 24px;
text-align: center;
}

.s3 .stat-box .num {
font-size: 48px; font-weight: 900; color: #ff6b35;
line-height: 1;
margin-bottom: 10px;
}

.s3 .stat-box .label {
font-size: 18px; color: rgba(255,255,255,0.5);
line-height: 1.4;
}

.s3 .platform-row {
position: absolute;
top: 980px; left: 70px; right: 70px;
display: flex; justify-content: space-around;
align-items: center;
}

.s3 .plat {
text-align: center;
}

.s3 .plat .icon { font-size: 36px; margin-bottom: 8px; }

.s3 .plat .name {
font-size: 18px; color: rgba(255,255,255,0.35); letter-spacing: 1px;
}

.s3 .plat .val {
font-size: 26px; font-weight: 700; color: #fff; margin-top: 4px;
}

.s3 .divider {
width: 1px; height: 80px;
background: rgba(255,255,255,0.1);
}

.s3 .bottom-bar {
position: absolute;
bottom: 0; left: 0; right: 0;
height: 8px;
background: linear-gradient(90deg, #ff6b35, #ff3366, #ff6b35);
}

/* ============================
SLIDE 4 — PACKAGES
============================ */
.s4 {
background: #fff;
position: relative;
}

.s4 .top-stripe {
position: absolute; top: 0; left: 0; right: 0;
height: 280px;
background: #1a2e4a;
}

.s4 .slide-num {
position: absolute; top: 40px; right: 70px;
color: rgba(255,255,255,0.3); font-size: 20px;
z-index: 2;
}

.s4 .dog-peek {
position: absolute;
font-size: 140px;
top: 60px; left: 70px;
z-index: 2;
}

.s4 .stripe-text {
position: absolute;
top: 50px; left: 250px;
z-index: 2;
}

.s4 .stripe-text .label {
color: rgba(255,255,255,0.5);
font-size: 20px; letter-spacing: 3px; margin-bottom: 10px;
}

.s4 .stripe-text .title {
font-size: 60px; font-weight: 900;
color: #fff;
line-height: 1;
}

.s4 .stripe-text .title span { color: #4dd8a0; }

.s4 .pkg-list {
position: absolute;
top: 310px; left: 70px; right: 70px;
display: flex; flex-direction: column; gap: 28px;
}

.s4 .pkg {
background: #f8f8f8;
border-radius: 20px;
padding: 36px 40px;
display: flex; align-items: center; justify-content: space-between;
border-left: 6px solid;
box-shadow: 0 2px 16px rgba(0,0,0,0.06);
}

.s4 .pkg.p1 { border-color: #4dd8a0; }
.s4 .pkg.p2 { border-color: #1a2e4a; }
.s4 .pkg.p3 { border-color: #ff8c42; }
.s4 .pkg.p4 { border-color: #9b59b6; }

.s4 .pkg .left .tag {
font-size: 17px; font-weight: 700; color: #888; letter-spacing: 2px;
margin-bottom: 8px;
}

.s4 .pkg .left .name {
font-size: 30px; font-weight: 900; color: #1a1a1a;
line-height: 1.2;
}

.s4 .pkg .right {
text-align: right;
}

.s4 .pkg .right .orig {
font-size: 18px; color: #bbb;
text-decoration: line-through; margin-bottom: 4px;
}

.s4 .pkg .right .price {
font-size: 44px; font-weight: 900;
line-height: 1;
}

.s4 .pkg.p1 .right .price { color: #00a060; }
.s4 .pkg.p2 .right .price { color: #1a2e4a; }
.s4 .pkg.p3 .right .price { color: #ff8c42; }
.s4 .pkg.p4 .right .price { color: #9b59b6; }

.s4 .pkg .right .unit {
font-size: 16px; color: #aaa; margin-top: 2px;
}

.s4 .bottom-tag {
position: absolute; bottom: 50px; left: 70px;
color: rgba(0,0,0,0.3); font-size: 20px;
}

/* ============================
SLIDE 5 — CTA
============================ */
.s5 {
background: #0a1628;
position: relative;
overflow: hidden;
}

.s5 .bg-radial {
position: absolute; inset: 0;
background: radial-gradient(ellipse 80% 60% at 50% 80%, rgba(0,200,120,0.2) 0%, transparent 60%);
}

.s5 .line-deco {
position: absolute;
width: 500px; height: 500px;
border: 1px solid rgba(0,200,120,0.1);
border-radius: 50%;
top: 50%; left: 50%; transform: translate(-50%, -50%);
}

.s5 .line-deco2 {
position: absolute;
width: 800px; height: 800px;
border: 1px solid rgba(0,200,120,0.05);
border-radius: 50%;
top: 50%; left: 50%; transform: translate(-50%, -50%);
}

.s5 .slide-num {
position: absolute; top: 60px; right: 70px;
color: rgba(255,255,255,0.2); font-size: 20px;
z-index: 2;
}

.s5 .dog-big {
position: absolute;
font-size: 320px;
top: 120px; left: 50%; transform: translateX(-50%);
z-index: 2;
animation: float 4s ease-in-out infinite;
filter: drop-shadow(0 0 80px rgba(0,230,140,0.25));
}

.s5 .cta-block {
position: absolute;
bottom: 320px; left: 70px; right: 70px;
text-align: center;
z-index: 2;
}

.s5 .cta-block .eyebrow {
color: #00e68c;
font-size: 22px; font-weight: 700; letter-spacing: 4px;
margin-bottom: 24px;
}

.s5 .cta-block .main {
font-size: 70px; font-weight: 900;
color: #fff; line-height: 1.1;
margin-bottom: 28px;
}

.s5 .cta-block .main em {
font-style: normal;
color: #00e68c;
}

.s5 .cta-block .sub {
font-size: 28px; color: rgba(255,255,255,0.55);
line-height: 1.6;
}

.s5 .cta-btn {
position: absolute;
bottom: 180px; left: 50%; transform: translateX(-50%);
background: #00e68c;
color: #0a1628;
font-size: 28px; font-weight: 900;
padding: 22px 80px;
border-radius: 60px;
letter-spacing: 2px;
white-space: nowrap;
z-index: 2;
box-shadow: 0 0 60px rgba(0,230,140,0.3);
}

.s5 .contact {
position: absolute;
bottom: 70px; left: 0; right: 0;
text-align: center;
z-index: 2;
}

.s5 .contact .name {
color: rgba(255,255,255,0.4);
font-size: 20px; letter-spacing: 2px; margin-bottom: 6px;
}

.s5 .contact .email {
color: rgba(255,255,255,0.25);
font-size: 19px;
}

</style>
</head>
<body>

<h1>Instagram 輪播 1080 × 1350 — Bosco ESG 特輯</h1>

<!-- ========== SLIDE 1 ========== -->

<div class="slide-wrapper s1">
  <div class="bg-grid"></div>
  <div class="glowing-circle"></div>

  <div class="top-bar">
    <div class="badge">2026 第22屆 ESG</div>
    <div class="slide-num">01 / 05</div>
  </div>

  <div class="dog">🐾</div>

  <div class="headline">
    <div class="sub">BOSCO × 遠見 ESG</div>
    <div class="main">永<span>續</span><br>不<span>是</span><br>選擇題</div>
    <div class="desc">從承諾到落地，企業永續競爭力的<br>關鍵一步，連我 Bosco 都懂！</div>
  </div>

  <div class="bottom-tag">
    <div class="acct">@我出去一下</div>
    <div class="swipe-hint">往左滑看更多 →</div>
  </div>
</div>

<!-- ========== SLIDE 2 ========== -->

<div class="slide-wrapper s2">
  <div class="accent-bar"></div>
  <div class="top-badge">ESG 全球趨勢</div>
  <div class="slide-num">02 / 05</div>
  <div class="dog-side">🐕</div>

  <div class="content">
    <div class="eyebrow">2026 TREND</div>
    <div class="title">從<span>承諾期</span><br>進入<span>落地期</span></div>
  </div>

  <div class="cards-area">
    <div class="card">
      <div class="icon">🌱</div>
      <div class="text">
        <div class="label">企業新使命</div>
        <div class="val">超越合規，永續成為商業增值策略</div>
      </div>
    </div>
    <div class="card">
      <div class="icon">🏥</div>
      <div class="text">
        <div class="label">永續醫療崛起</div>
        <div class="val">Sustainable Healthcare 成全球標準</div>
      </div>
    </div>
    <div class="card">
      <div class="icon">🏆</div>
      <div class="text">
        <div class="label">獲獎的真正意義</div>
        <div class="val">將永續轉化為商業價值的卓越能力</div>
      </div>
    </div>
  </div>

  <div class="bottom-tag">@我出去一下</div>
</div>

<!-- ========== SLIDE 3 ========== -->

<div class="slide-wrapper s3">
  <div class="noise"></div>
  <div class="big-num">147</div>
  <div class="slide-num">03 / 05</div>
  <div class="top-label">媒體聲量實力</div>
  <div class="dog-top">🐶</div>

  <div class="headline">
    <div class="main">ESG 議題<br><em>聲量第一</em><br>媒體平台</div>
  </div>

  <div class="stats-row">
    <div class="stat-box">
      <div class="num">147萬</div>
      <div class="label">Facebook<br>粉絲</div>
    </div>
    <div class="stat-box">
      <div class="num">10.8萬</div>
      <div class="label">YouTube<br>訂閱</div>
    </div>
    <div class="stat-box">
      <div class="num">700+</div>
      <div class="label">Podcast<br>集數</div>
    </div>
  </div>

  <div class="platform-row">
    <div class="plat">
      <div class="icon">📘</div>
      <div class="name">Facebook</div>
      <div class="val">147+ 萬</div>
    </div>
    <div class="divider"></div>
    <div class="plat">
      <div class="icon">📷</div>
      <div class="name">Instagram</div>
      <div class="val">19+ 萬</div>
    </div>
    <div class="divider"></div>
    <div class="plat">
      <div class="icon">💬</div>
      <div class="name">LINE</div>
      <div class="val">22+ 萬</div>
    </div>
    <div class="divider"></div>
    <div class="plat">
      <div class="icon">▶️</div>
      <div class="name">YouTube</div>
      <div class="val">10.8 萬</div>
    </div>
  </div>

  <div class="bottom-bar"></div>
</div>

<!-- ========== SLIDE 4 ========== -->

<div class="slide-wrapper s4">
  <div class="top-stripe"></div>
  <div class="slide-num">04 / 05</div>
  <div class="dog-peek">🐾</div>

  <div class="stripe-text">
    <div class="label">贏家專屬方案</div>
    <div class="title">四大<span>套餐</span><br>隨你挑</div>
  </div>

  <div class="pkg-list">
    <div class="pkg p1">
      <div class="left">
        <div class="tag">方案 1</div>
        <div class="name">數位原生廣編<br>文章版</div>
      </div>
      <div class="right">
        <div class="orig">原價 40萬</div>
        <div class="price">20萬</div>
        <div class="unit">未稅起</div>
      </div>
    </div>
    <div class="pkg p2">
      <div class="left">
        <div class="tag">方案 2</div>
        <div class="name">紙本＋數位<br>原生廣編</div>
      </div>
      <div class="right">
        <div class="orig">原價 55萬</div>
        <div class="price">35萬</div>
        <div class="unit">未稅起</div>
      </div>
    </div>
    <div class="pkg p3">
      <div class="left">
        <div class="tag">方案 3</div>
        <div class="name">遠見 Podcast<br>訪談＋Reels</div>
      </div>
      <div class="right">
        <div class="orig">原價 45.5萬</div>
        <div class="price">20萬</div>
        <div class="unit">未稅起</div>
      </div>
    </div>
    <div class="pkg p4">
      <div class="left">
        <div class="tag">方案 4</div>
        <div class="name">YouTube 訪談<br>＋Reels ×2</div>
      </div>
      <div class="right">
        <div class="price">25萬</div>
        <div class="unit">未稅</div>
      </div>
    </div>
  </div>

  <div class="bottom-tag">@我出去一下</div>
</div>

<!-- ========== SLIDE 5 ========== -->

<div class="slide-wrapper s5">
  <div class="bg-radial"></div>
  <div class="line-deco"></div>
  <div class="line-deco2"></div>

  <div class="slide-num">05 / 05</div>

  <div class="dog-big">🐕</div>

  <div class="cta-block">
    <div class="eyebrow">CALL TO ACTION</div>
    <div class="main">讓 Bosco 幫你<br><em>搶得版面！</em></div>
    <div class="sub">2026 ESG 得獎企業限定優惠<br>搭配 5月號雜誌專題報導<br>品牌曝光 × 永續價值 一次到位</div>
  </div>

  <div class="cta-btn">立即詢問合作方案 →</div>

  <div class="contact">
    <div class="name">遠見雜誌 整合傳播部 郭燕蓉</div>
    <div class="email">kathy_kuo@cwgv.com.tw ｜ 02-2517-3688#807</div>
  </div>
</div>

</body>
</html>
