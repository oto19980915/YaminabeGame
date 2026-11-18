<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>闇鍋～YAMINABE～ゲーム - 食材選択確認</title>
    <!-- CSSファイルの読み込み -->
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style02.css">
      <!-- 手札の画像サイズ調整 -->
	<style>
	    /* 手札のカード配置 */
	    .hand-cards-slot {
	        display: flex;
	        flex-wrap: nowrap;
	        gap: 10px;
	        align-items: flex-start;
	        overflow-x: auto;
	    }
	
	    /* 食材カードの大きさ */
	    .hand-cards-slot .hand-card {
	        width: 100px;
	        height: 140px;
	        flex: 0 0 100px;
	        overflow: hidden;
	        box-sizing: border-box;
	    }
	
	    /* 食材カード画像の大きさ */
	    .hand-cards-slot .hand-card img {
	        display: block;
	        width: 100%;
	        height: 110px;
	        object-fit: contain;
	    }
	
	    /* 食材名 */
	    .hand-cards-slot .hand-card span {
	        display: block;
	        text-align: center;
	        font-size: 12px;
	    }
	</style>
      
</head>
<body>


<!-- 画面上部の共通レイアウト（あそびかた・設定） -->
    <header class="game-header">
        <nav class="common-nav">
            <a href="howto.html" class="nav-link" target="_blank" rel="noopener noreferrer">あそびかた</a>
            <span class="nav-separator">|</span>
            <!-- JavaScriptで別ウィンドウを開く設定リンク -->
            <a href="#" id="settings-link" class="nav-link">設定</a>
        </nav>
    </header>


    <!-- メインコンテンツ（背景として薄っすら見せる、またはそのままのレイアウト） -->
    <main class="game-container">
        
        <!-- 上段：食材フィールド一覧 -->
        <section class="foodfield-section">
        
			<p class="field-title">食材フィールド</p>

		    <!-- ラジオボタンと「はい」を同じフォームにする -->
		    <form id="food-select-form"
		          action="${pageContext.request.contextPath}/SelectFoodFieldServlet"
		          method="post">
		
		        <div class="field-cards-container">
			
			            <!-- 海 -->
			            <label class="field-card-label">
			                <input type="radio" name="foodFieldId" value="1" required>
			
			                <div class="field-card">
			                    <span class="field-name">海</span>
			
			                    <img src="${pageContext.request.contextPath}${sessionScope.player.foodFields[0].imageUrl}"
			                         alt="海">
			
			                    <span class="card-count">
			                        残: ${fn:length(sessionScope.player.umi)}枚
			                    </span>
			                </div>
			            </label>
			
			            <!-- 田畑 -->
			            <label class="field-card-label">
			                <input type="radio"
			                       name="foodFieldId"
			                       value="2">
			
			                <div class="field-card">
			                    <span class="field-name">田畑</span>
			
			                    <img src="${pageContext.request.contextPath}${sessionScope.player.foodFields[1].imageUrl}"
			                         alt="田畑">
			
			                    <span class="card-count">
			                        残: ${fn:length(sessionScope.player.tahata)}枚
			                    </span>
			                </div>
			            </label>
			
			            <!-- 牧場 -->
			            <label class="field-card-label">
			                <input type="radio"
			                       name="foodFieldId"
			                       value="3">
			
			                <div class="field-card">
			                    <span class="field-name">牧場</span>
			
			                    <img src="${pageContext.request.contextPath}${sessionScope.player.foodFields[2].imageUrl}"
			                         alt="牧場">
			
			                    <span class="card-count">
			                        残: ${fn:length(sessionScope.player.bokuzyou)}枚
			                    </span>
			                </div>
			            </label>
			
			            <!-- 店 -->
			            <label class="field-card-label">
			                <input type="radio"
			                       name="foodFieldId"
			                       value="4">
			
			                <div class="field-card">
			                    <span class="field-name">店</span>
			
			                    <img src="${pageContext.request.contextPath}${sessionScope.player.foodFields[3].imageUrl}"
			                         alt="店">
			
			                    <span class="card-count">
			                        残: ${fn:length(sessionScope.player.mise)}枚
			                    </span>
			                </div>
		            	</label>
		
		        	</div>
		    	</form>
		</section>

        <!-- 中段：なべエリア ＆ メッセージ -->
        <section class="nabe-center-section">
            <div class="nabe-status-text">なべのなかみ ${fn:length(sessionScope.player.foodHand)}/5</div>
            
            <div class="nabe-pot-container">
                <div class="pot-graphic">
                    <div class="steam"></div>
                    <div class="pot-body">
                        <span class="pot-label">闇鍋</span>
                    </div>
                </div>
            </div>

            <!-- ② 添付画像のポップアップイメージ部分 -->
            <div id="select-confirm-popup" class="select-confirm-banner">
                <span class="popup-label-take">食材</span>
                <span class="popup-text">をとりますか？</span>
                <!-- 「はい」をクリックすると、カードを手札に加えるサーブレットへ送信 -->
                <button type="submit" form="food-select-form" class="btn popup-yes-btn">はい</button>
            </div>


            <p class="action-message">
                選択したフィールドから食材を取得します。
            </p>
        </section>

        <!-- 下段：手札エリア -->
        <section class="hand-section">
            <div class="hand-header-row">
                <p class="hand-title">手札</p>
            </div>
			<div class="hand-content-row">
			
			    <div class="hand-cards-slot">
			
			        <!-- FoodHandの食材カードを表示 -->
			        <c:forEach var="card" items="${sessionScope.player.foodHand}">
			
			            <div class="hand-card">
			
			                <c:choose>
			
			                    <%-- 表向きの食材カード --%>
			                    <c:when test="${card.visible}">
			
			                        <img src="${pageContext.request.contextPath}${card.imageUrl}"
			                             alt="${card.name}">
			
			                        <span>${card.name}</span>

			                    </c:when>
			
			                    <%-- 裏向きの食材カード --%>
			                    <c:otherwise>
			
			                        <c:forEach var="field"
			                                   items="${sessionScope.player.foodFields}">
			
			                            <c:if test="${field.fieldId == card.fieldId}">
			
			                                <img src="${pageContext.request.contextPath}${field.imageUrl}"
			                                     alt="裏向きの食材カード">
			
			                            </c:if>
			
			                        </c:forEach>
			
			                    </c:otherwise>
			
			                </c:choose>
			
			            </div>
			
			        </c:forEach>
			
			        <!-- 5枚未満の場合は残りを空枠で表示 -->
                        <c:if test="${fn:length(sessionScope.player.foodHand) < 5}">
                            <c:forEach begin="1" end="${5 - fn:length(sessionScope.player.foodHand)}">
                                <div class="hand-card is-hidden"><div class="card-back-pattern"></div></div>
                            </c:forEach>
                        </c:if>
			
			    </div>
			
			</div>

        </section>

    </main>

    <!-- JavaScriptファイルの読み込み -->
<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>