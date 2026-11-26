<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html><html lang="ja"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>ラウンド結果 - 闇鍋ゲーム</title>
 <!-- ファビコン表示-->
 <link rel="icon" href="img/yami_ico.png">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style02.css">
<style>
:root{color-scheme:dark;--gold:#f1d39a;--faint:#c7bdad;--panel:rgba(12,10,13,.88)}
*{box-sizing:border-box}body.yb-result{display:block;margin:0;min-height:100vh;color:white;background:#090708;font-family:"Helvetica Neue",Arial,"Hiragino Kaku Gothic ProN","Meiryo",sans-serif}
.yb-background{position:fixed;inset:0;background:linear-gradient(90deg,rgba(0,0,0,.67),rgba(0,0,0,.30),rgba(0,0,0,.72)),url("${pageContext.request.contextPath}/img/room.jpg") center/cover no-repeat;z-index:-1}
.yb-nav{display:flex;align-items:center;justify-content:space-between;gap:15px;padding:18px clamp(18px,4vw,55px);font-weight:700;font-size:14px;letter-spacing:.03em}
.yb-nav .right{display:flex;gap:16px;align-items:center}.yb-nav a{color:#e8e5e0;text-decoration:none}.yb-nav a:hover{text-decoration:underline}.yb-nav .sub{color:#dfc9a4}
.yb-stage{width:min(1000px,94vw);min-height:calc(100vh - 100px);margin:0 auto 25px;padding:34px clamp(20px,4vw,50px) 28px;text-align:center;border:1px solid rgba(255,255,255,.14);border-radius:11px;background:radial-gradient(ellipse at 50% 24%,rgba(59,51,59,.83),rgba(13,11,15,.95) 69%,rgba(5,5,6,.97));box-shadow:0 25px 70px #000a,inset 0 0 45px #000a;position:relative;overflow:hidden}
.yb-stage:before{content:"";pointer-events:none;position:absolute;inset:0;background:url("${pageContext.request.contextPath}/img/back.jpg") center 33%/min(570px,75%) auto no-repeat;opacity:.13;mix-blend-mode:screen}
.yb-stage>*{position:relative}.yb-eyebrow{font-size:14px;letter-spacing:.15em;font-weight:800;color:var(--gold)}
.yb-heading{font-size:clamp(30px,5vw,55px);line-height:1.2;margin:12px 0 10px;font-weight:900;letter-spacing:.05em;text-shadow:0 3px 12px #000}
.yb-marker{display:inline-block;padding:7px 20px;border:1px solid #ffffff4d;background:#0007;border-radius:999px;font-weight:800;margin:10px auto 16px}
.yb-muted{color:var(--faint);font-size:14px}.yb-section-title{font-size:clamp(15px,2vw,20px);font-weight:800;text-align:left;margin:22px 0 10px}
.yb-foodcards{display:grid;grid-template-columns:repeat(5,var(--yb-card-width));--yb-card-width:clamp(100px,calc((100vw - 120px)/5),147px);gap:12px;margin:54px auto 12px;width:max-content;max-width:100%;overflow-x:auto;justify-content:start;padding:0 0 10px}
.yb-foodcard{box-sizing:border-box;width:var(--yb-card-width);aspect-ratio:147 / 254;height:auto;position:relative;border-radius:12px;overflow:hidden;background:linear-gradient(150deg,#7b7977,#333034);border:2px solid #e5d8c0;box-shadow:0 6px 18px #0009;display:flex;flex-direction:column}
.yb-foodcard img{width:100%;height:100%;object-fit:cover;display:block}
.yb-foodcard.empty{border-style:dashed;background:#ffffff17;align-items:center;justify-content:center;color:#c4b8a9;font-size:26px}
.yb-scoregrid{display:grid;grid-template-columns:1fr 1fr;gap:18px;text-align:left;margin:12px auto;max-width:740px}.yb-panel{padding:18px 20px;background:#0605079c;border:1px solid #ffffff2c;border-radius:9px}
.yb-score-number{font-size:clamp(35px,5vw,56px);font-weight:900;color:white;line-height:1.2}.yb-score-number small{font-size:21px;margin-left:6px}.yb-roles{list-style:none;padding:0;margin:6px 0}.yb-roles li{display:flex;justify-content:space-between;gap:10px;border-bottom:1px solid #ffffff20;padding:7px 0}.yb-roles li:last-child{border:0}
.yb-role-item{display:flex!important;justify-content:space-between;align-items:baseline;gap:8px;font-size:13px}.yb-role-label{min-width:0;flex:1;overflow-wrap:anywhere}.yb-role-ingredients{color:var(--faint);font-size:12px;font-weight:500}.yb-role-points{white-space:nowrap;flex-shrink:0}.yb-status{font-size:17px;font-weight:900;color:#ffdf97}.yb-status.fail{color:#d8c3c3}.yb-actions{display:flex;justify-content:flex-end;gap:12px;flex-wrap:wrap;margin-top:27px}
.yb-btn{border:1px solid #777;background:#373536;color:white;padding:13px 26px;font:700 15px inherit;font-family:inherit;font-weight:800;border-radius:6px;cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center;min-width:170px;min-height:47px;box-shadow:0 3px 8px #0005}.yb-btn:hover{background:#525052}.yb-btn.primary{background:#4a3c2b;border-color:#c2a77b}.yb-btn.primary:hover{background:#645034}
.yb-scoreboard{max-width:700px;margin:22px auto;display:grid;gap:9px}.yb-score-row{display:grid;grid-template-columns:100px 1fr 110px;align-items:center;gap:12px;text-align:left;background:#0706099c;border:1px solid #ffffff25;border-radius:8px;padding:12px 16px;font-weight:800}.yb-score-track{height:11px;background:#ffffff24;border-radius:15px;overflow:hidden}.yb-score-track span{display:block;height:100%;border-radius:15px;background:linear-gradient(90deg,#ad8055,#f6daa3)}
.yb-total{font-size:clamp(25px,4vw,40px);font-weight:900;margin:10px auto;color:#fff}.yb-title-name{font-size:clamp(24px,4.5vw,43px);font-weight:900;border-bottom:3px solid #e7dbbd;display:inline-block;margin:12px auto 18px;padding:0 16px 10px;text-shadow:0 4px 15px #000}.yb-finish{font-size:clamp(28px,4.5vw,50px);font-weight:900;margin:14px auto}
@media(max-width:640px){.yb-stage{padding:26px 14px 24px;min-height:auto}.yb-foodcards{gap:12px;margin-top:34px}.yb-foodcard{border-width:2px}.yb-scoregrid{grid-template-columns:1fr}.yb-score-row{grid-template-columns:72px 1fr 75px;font-size:12px;padding:11px 9px}.yb-nav{padding:15px}.yb-nav .right{gap:8px}.yb-actions{justify-content:center}.yb-btn{width:100%}}
</style>
</head>
<body class="yb-result"><div class="yb-background" aria-hidden="true"></div>
<header class="yb-nav"><span class="sub">ラウンド ${round.number}/3　　目標スコア ${target}点</span><nav class="right"><a href="${pageContext.request.contextPath}/tutorial.html" target="_blank" rel="noopener">あそびかた</a><span aria-hidden="true">|</span><a href="${pageContext.request.contextPath}/start">スタートへ</a></nav></header>

<main class="yb-stage">
  <div class="yb-eyebrow">ROUND <c:out value="${round.number}" default="—" /> / 3</div>
  <h1 class="yb-heading">結果発表</h1>
  <div class="yb-marker"><c:choose><c:when test="${passed}"><span class="yb-status">目標達成！</span></c:when><c:otherwise><span class="yb-status fail">目標未達成</span></c:otherwise></c:choose></div>
  <div class="yb-foodcards" aria-label="今回の食材カード">
    <c:forEach var="food" items="${round.foodHand}">
      <div class="yb-foodcard">
        <c:choose>
                  <c:when test="${food.foodId eq 1}"><img src="${pageContext.request.contextPath}/img/cards/01_kani.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 2}"><img src="${pageContext.request.contextPath}/img/cards/02_ebi.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 3}"><img src="${pageContext.request.contextPath}/img/cards/03_sakana.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 4}"><img src="${pageContext.request.contextPath}/img/cards/04_kai.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 5}"><img src="${pageContext.request.contextPath}/img/cards/05_konbu.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 6}"><img src="${pageContext.request.contextPath}/img/cards/06_hakusai.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 7}"><img src="${pageContext.request.contextPath}/img/cards/07_daikon.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 8}"><img src="${pageContext.request.contextPath}/img/cards/08_kinoko.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 9}"><img src="${pageContext.request.contextPath}/img/cards/09_jagaimo.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 10}"><img src="${pageContext.request.contextPath}/img/cards/10_gohan.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 11}"><img src="${pageContext.request.contextPath}/img/cards/11_gyuniku.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 12}"><img src="${pageContext.request.contextPath}/img/cards/12_butaniku.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 13}"><img src="${pageContext.request.contextPath}/img/cards/13_tamago.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 14}"><img src="${pageContext.request.contextPath}/img/cards/14_gyunyu.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 15}"><img src="${pageContext.request.contextPath}/img/cards/15_cheese.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 16}"><img src="${pageContext.request.contextPath}/img/cards/16_tofu.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 17}"><img src="${pageContext.request.contextPath}/img/cards/17_kimchi.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 18}"><img src="${pageContext.request.contextPath}/img/cards/18_umeboshi.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 19}"><img src="${pageContext.request.contextPath}/img/cards/19_spice.png" alt="${fn:escapeXml(food.name)}"></c:when>
                  <c:when test="${food.foodId eq 20}"><img src="${pageContext.request.contextPath}/img/cards/20_komugiko.png" alt="${fn:escapeXml(food.name)}"></c:when>
          <c:otherwise><div class="yb-foodcard empty">食材</div></c:otherwise>
        </c:choose>
        
      </div>
    </c:forEach>
    <c:if test="${empty round.foodHand}"><c:forEach begin="1" end="5"><div class="yb-foodcard empty">？</div></c:forEach></c:if>
  </div>
  <div class="yb-scoregrid">
    <section class="yb-panel"><h2 class="yb-section-title" style="margin-top:0">できた役</h2>
       <c:choose>
         <c:when test="${empty matchedRoles}"><p class="yb-muted">成立した役はありません。</p></c:when>
         <c:otherwise>
           <ul class="yb-roles">
             <c:forEach var="role" items="${matchedRoles}">
               <li class="yb-role-item">
                 <span class="yb-role-label"><c:out value="${role.name}" /><c:if test="${not empty role.requiredIds}"><span class="yb-role-ingredients">（<c:forEach var="requiredId" items="${role.requiredIds}" varStatus="st"><c:set var="ingredientName" value="" /><c:forEach var="food" items="${round.foodHand}"><c:if test="${food.foodId eq requiredId}"><c:set var="ingredientName" value="${food.name}" /></c:if></c:forEach><c:if test="${not st.first}"> ＋ </c:if><c:out value="${ingredientName}" /></c:forEach>）</span></c:if></span>
                 <strong class="yb-role-points"><c:out value="${role.score}" />点</strong>
               </li>
             </c:forEach>
           </ul>
         </c:otherwise>
       </c:choose>
    </section>
    <section class="yb-panel"><h2 class="yb-section-title" style="margin-top:0">合計点数</h2><div class="yb-score-number"><c:out value="${score}" default="—"/><small>点</small></div><p class="yb-muted">目標：<c:out value="${target}" default="—"/> 点</p></section>
  </div>
  <div class="yb-actions">
    <c:choose>
      <c:when test="${round.number lt 3}">
        <c:choose>
          <c:when test="${passed}"><a class="yb-btn" href="${pageContext.request.contextPath}/title?preview=1">結果・称号を確認</a></c:when>
          <c:otherwise><a class="yb-btn primary" href="${pageContext.request.contextPath}/title">結果・称号を確認</a></c:otherwise>
        </c:choose>
        <c:if test="${passed}">
          <form method="post" action="${pageContext.request.contextPath}/GameStartServlet">
            <input type="hidden" name="action" value="nextRound">
            <button class="yb-btn primary" type="submit">次のラウンドへ</button>
          </form>
        </c:if>
      </c:when>
      <c:otherwise>
        <a class="yb-btn primary" href="${pageContext.request.contextPath}/title">結果・称号を確認</a>
      </c:otherwise>
    </c:choose>
  </div>
</main></body></html>
