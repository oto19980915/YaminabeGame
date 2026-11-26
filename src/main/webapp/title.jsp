<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja"><head><meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>最終結果 - 闇鍋ゲーム</title>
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
.yb-foodcards{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:clamp(6px,1.7vw,16px);margin:20px auto 12px;max-width:750px}
.yb-foodcard{min-width:0;aspect-ratio:3/4;position:relative;border-radius:7px;overflow:hidden;background:linear-gradient(150deg,#7b7977,#333034);border:3px solid #e5d8c0;box-shadow:0 6px 18px #0009;display:flex;flex-direction:column}
.yb-foodcard img{width:100%;height:100%;object-fit:cover;display:block}.yb-foodcard .foodlabel{position:absolute;bottom:0;left:0;right:0;background:linear-gradient(transparent,#000d);padding:23px 4px 7px;font-size:clamp(11px,1.6vw,15px);font-weight:800;text-shadow:0 2px 5px #000}
.yb-foodcard.empty{border-style:dashed;background:#ffffff17;align-items:center;justify-content:center;color:#c4b8a9;font-size:26px}
.yb-scoregrid{display:grid;grid-template-columns:1fr 1fr;gap:18px;text-align:left;margin:12px auto;max-width:740px}.yb-panel{padding:18px 20px;background:#0605079c;border:1px solid #ffffff2c;border-radius:9px}
.yb-score-number{font-size:clamp(35px,5vw,56px);font-weight:900;color:white;line-height:1.2}.yb-score-number small{font-size:21px;margin-left:6px}.yb-roles{list-style:none;padding:0;margin:6px 0}.yb-roles li{display:flex;justify-content:space-between;gap:10px;border-bottom:1px solid #ffffff20;padding:7px 0}.yb-roles li:last-child{border:0}
.yb-status{font-size:17px;font-weight:900;color:#ffdf97}.yb-status.fail{color:#d8c3c3}.yb-actions{display:flex;justify-content:flex-end;gap:12px;flex-wrap:wrap;margin-top:27px}
.yb-btn{border:1px solid #777;background:#373536;color:white;padding:13px 26px;font:700 15px inherit;font-family:inherit;font-weight:800;border-radius:6px;cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;justify-content:center;min-width:170px;min-height:47px;box-shadow:0 3px 8px #0005}.yb-btn:hover{background:#525052}.yb-btn.primary{background:#4a3c2b;border-color:#c2a77b}.yb-btn.primary:hover{background:#645034}
.yb-scoreboard{max-width:700px;margin:22px auto;display:grid;gap:9px}.yb-score-row{display:grid;grid-template-columns:100px 1fr 110px;align-items:center;gap:12px;text-align:left;background:#0706099c;border:1px solid #ffffff25;border-radius:8px;padding:12px 16px;font-weight:800}.yb-score-track{height:11px;background:#ffffff24;border-radius:15px;overflow:hidden}.yb-score-track span{display:block;height:100%;border-radius:15px;background:linear-gradient(90deg,#ad8055,#f6daa3)}
.yb-total{font-size:clamp(25px,4vw,40px);font-weight:900;margin:10px auto;color:#fff}.yb-title-name{font-size:clamp(24px,4.5vw,43px);font-weight:900;border-bottom:3px solid #e7dbbd;display:inline-block;margin:12px auto 18px;padding:0 16px 10px;text-shadow:0 4px 15px #000}.yb-finish{font-size:clamp(28px,4.5vw,50px);font-weight:900;margin:14px auto}
@media(max-width:640px){.yb-stage{padding:26px 14px 24px;min-height:auto}.yb-foodcards{gap:5px}.yb-foodcard{border-width:2px}.yb-scoregrid{grid-template-columns:1fr}.yb-score-row{grid-template-columns:72px 1fr 75px;font-size:12px;padding:11px 9px}.yb-nav{padding:15px}.yb-nav .right{gap:8px}.yb-actions{justify-content:center}.yb-btn{width:100%}}

/* 最終結果：原案のラウンド別手札を画像で表示 */
.yb-scoreboard{max-width:850px;margin:22px auto 28px;display:grid;gap:13px}
.yb-hand-row{display:grid;grid-template-columns:108px minmax(0,1fr) 95px;align-items:center;gap:16px;text-align:left;background:#070609b9;border:1px solid #ffffff2b;border-radius:10px;padding:12px 16px}
.yb-hand-round{font-size:17px;font-weight:900;white-space:nowrap}
.yb-handcards{display:flex;justify-content:center;gap:clamp(6px,1.15vw,12px);min-width:0}
.yb-handcard{width:min(75px,calc((100% - 32px)/5));aspect-ratio:147 / 254;border:2px solid #e6d8bf;border-radius:8px;overflow:hidden;flex:0 1 75px;background:#1b181b;box-shadow:0 4px 12px #0009}
.yb-handcard img{display:block;width:100%;height:100%;object-fit:cover}
.yb-handcard.empty{display:flex;align-items:center;justify-content:center;color:#b6a998;border-style:dashed;font-size:22px}
.yb-hand-points{text-align:right;font-size:19px;font-weight:900;white-space:nowrap}
.yb-total{margin:24px auto 19px;font-size:clamp(37px,5.3vw,65px);font-weight:900;line-height:1.2;text-shadow:0 3px 12px #000}
.yb-total small{font-size:.48em;margin-left:5px}
.yb-finish{font-size:clamp(15px,2vw,21px);letter-spacing:.09em;font-weight:800;color:var(--gold);margin:12px auto 0}
.yb-title-name{font-size:clamp(33px,5.6vw,61px);font-weight:900;line-height:1.3;border-bottom:3px solid #e7dbbd;display:inline-block;margin:13px auto 24px;padding:0 12px 11px;text-shadow:0 4px 15px #000}
@media(max-width:650px){.yb-hand-row{grid-template-columns:1fr auto;gap:9px;padding:11px}.yb-hand-round{font-size:15px}.yb-hand-points{font-size:15px}.yb-handcards{grid-column:1 / -1;grid-row:2;justify-content:center}.yb-handcard{width:min(68px,calc((100% - 32px)/5))}.yb-scoreboard{gap:11px}.yb-title-name{margin-top:11px}}
</style>
</head>
<body class="yb-result">
<div class="yb-background" aria-hidden="true"></div>
<c:set var="displayRound" value="${not empty player.roundResults ? fn:length(player.roundResults) : fn:length(sessionScope.player.roundResults)}" />
<header class="yb-nav"><span class="sub"><c:choose><c:when test="${param.preview eq '1'}">ラウンド <c:out value="${displayRound}"/>/3　途中経過</c:when><c:when test="${displayRound lt 3}">ラウンド <c:out value="${displayRound}"/>/3　敗退・最終結果</c:when><c:otherwise>ラウンド 3/3　最終結果</c:otherwise></c:choose></span><nav class="right"><a href="${pageContext.request.contextPath}/tutorial.html" target="_blank" rel="noopener">あそびかた</a><span aria-hidden="true">|</span><a href="${pageContext.request.contextPath}/start.jsp">スタートへ</a></nav></header>

<c:if test="${param.preview eq '1' and empty sessionScope.player}">
  <c:redirect url="/start"/>
</c:if>
<main class="yb-stage">
  <div class="yb-eyebrow"><c:choose><c:when test="${param.preview eq '1'}">ROUND PROGRESS</c:when><c:otherwise>GAME COMPLETE</c:otherwise></c:choose></div>
  <h1 class="yb-heading">あなたの称号は？</h1>
  <p class="yb-muted"><c:choose><c:when test="${displayRound lt 3}"><c:out value="${displayRound}"/>ラウンドまでの獲得得点</c:when><c:otherwise>3ラウンドの獲得得点</c:otherwise></c:choose></p>
  <div class="yb-scoreboard" aria-label="各ラウンドの手札と得点">
  <c:forEach var="r" items="${param.preview eq '1' ? sessionScope.player.roundResults : player.roundResults}">
    <div class="yb-hand-row">
      <span class="yb-hand-round">ラウンド <c:out value="${r.number}"/></span>
      <div class="yb-handcards" aria-label="ラウンド ${r.number} の食材手札">
        <c:forEach var="food" items="${r.foodHand}">
          <div class="yb-handcard"><c:choose>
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
            <c:otherwise><span class="yb-handcard empty">？</span></c:otherwise>
          </c:choose></div>
        </c:forEach>
        <c:if test="${empty r.foodHand}"><c:forEach begin="1" end="5"><div class="yb-handcard empty">？</div></c:forEach></c:if>
      </div>
      <span class="yb-hand-points"><c:choose><c:when test="${not empty r.foodHand}"><c:out value="${r.score}"/> 点</c:when><c:otherwise>— 点</c:otherwise></c:choose></span>
    </div>
  </c:forEach>
  <c:if test="${empty player.roundResults}">
    <c:forEach begin="1" end="3" var="i">
      <div class="yb-hand-row"><span class="yb-hand-round">ラウンド ${i}</span>
        <div class="yb-handcards"><c:forEach begin="1" end="5"><div class="yb-handcard empty">？</div></c:forEach></div>
        <span class="yb-hand-points">— 点</span></div>
    </c:forEach>
  </c:if>
</div>
  <c:if test="${param.preview eq '1'}">
    <c:set var="previewTotal" value="0"/>
    <c:forEach var="r" items="${sessionScope.player.roundResults}">
      <c:if test="${not empty r.foodHand}"><c:set var="previewTotal" value="${previewTotal + r.score}"/></c:if>
    </c:forEach>
  </c:if>
  <p class="yb-total">合計 <c:choose><c:when test="${param.preview eq '1'}"><c:out value="${previewTotal}"/></c:when><c:otherwise><c:out value="${totalScore}" default="—"/></c:otherwise></c:choose><small>点</small></p>
  <h2 class="yb-finish"><c:choose><c:when test="${param.preview eq '1'}">現在の称号（暫定）</c:when><c:otherwise>獲得称号</c:otherwise></c:choose></h2>
  <div class="yb-title-name"><c:out value="${titleName}" default="称号未確定"/></div>
  <div class="yb-actions">
    <c:if test="${param.preview eq '1'}"><a class="yb-btn" href="${pageContext.request.contextPath}/result">ラウンド結果へ戻る</a></c:if>
    <a class="yb-btn primary" href="${pageContext.request.contextPath}/start">スタート画面に戻る</a>
  </div>
</main></body></html>
