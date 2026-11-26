<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>闇鍋～YAMINABE～ゲーム</title>
    <!-- ファビコン表示-->
        <link rel="icon" href="img/yami_ico.png">
    <!-- CSSファイルの読み込み -->
    <link rel="stylesheet" href="css/style02.css">
</head>
<body>

    <!-- 画面上部の共通レイアウト（ラウンド数、目標スコア、あそびかた・設定） -->
    <header class="game-header">
        <div class="header-left" style="position: absolute; left: 30px; top: 15px;">
            <span class="round-display">ラウンド数 ${sessionScope.player.roundNo}/3</span>
            <span class="target-score" style="margin-left: 20px;">目標スコア ${sessionScope.player.targetScore}点</span>
        </div>
        <nav class="common-nav">
            <a href="tutorial.html" class="nav-link" target="_blank" rel="noopener noreferrer">あそびかた</a>
            <span class="nav-separator">|</span>
            <a href="#" id="settings-link" class="nav-link">設定</a>
        </nav>
    </header>

    <!-- 背景のイラスト -->
    <div class="nabe-image-wrap">
        <img src="${pageContext.request.contextPath}/img/room.jpg" alt="部屋の背景画像" class="nabe-img">
    </div>

    <main class="game-container">
        
        <!-- 上段：食材フィールドの4分類表示（選択不可） -->
        <section class="foodfield-section">
            <p class="field-title">食材フィールド</p>
            <div class="field-cards-container">
                <!-- 海 -->
                <div class="field-card">
                    <span class="field-name">海</span>
                    <img src="${pageContext.request.contextPath}${not empty sessionScope.player.foodFields ? sessionScope.player.foodFields[0].imageUrl : (not empty umiFieldCards ? umiFieldCards[0].imageUrl : '/img/default_card.png')}" alt="海">
                    <span class="card-count">残: ${not empty sessionScope.player.umi ? fn:length(sessionScope.player.umi) : (not empty umiFieldCards ? umiFieldCards.size() : '0')}枚</span>
                </div>
                <!-- 田畑 -->
                <div class="field-card">
                    <span class="field-name">田畑</span>
                    <img src="${pageContext.request.contextPath}${not empty sessionScope.player.foodFields ? sessionScope.player.foodFields[1].imageUrl : (not empty yamaFieldCards ? yamaFieldCards[0].imageUrl : '/img/default_card.png')}" alt="田畑">
                    <span class="card-count">残: ${not empty sessionScope.player.tahata ? fn:length(sessionScope.player.tahata) : (not empty yamaFieldCards ? yamaFieldCards.size() : '0')}枚</span>
                </div>
                <!-- 牧場 -->
                <div class="field-card">
                    <span class="field-name">牧場</span>
                    <img src="${pageContext.request.contextPath}${not empty sessionScope.player.foodFields ? sessionScope.player.foodFields[2].imageUrl : (not empty farmFieldCards ? farmFieldCards[0].imageUrl : '/img/default_card.png')}" alt="牧場">
                    <span class="card-count">残: ${not empty sessionScope.player.bokuzyou ? fn:length(sessionScope.player.bokuzyou) : (not empty farmFieldCards ? farmFieldCards.size() : '0')}枚</span>
                </div>
                <!-- 店 -->
                <div class="field-card">
                    <span class="field-name">店</span>
                    <img src="${pageContext.request.contextPath}${not empty sessionScope.player.foodFields ? sessionScope.player.foodFields[3].imageUrl : (not empty marketFieldCards ? marketFieldCards[0].imageUrl : '/img/default_card.png')}" alt="店">
                    <span class="card-count">残: ${not empty sessionScope.player.mise ? fn:length(sessionScope.player.mise) : (not empty marketFieldCards ? marketFieldCards.size() : '0')}枚</span>
                </div>
            </div>
        </section>

        <!-- 中段：なべエリア ＆ アクション選択ボタン -->
        <section class="nabe-center-section">
            <c:set var="handCards" value="${not empty sessionScope.player.foodHand ? sessionScope.player.foodHand : playerHand}" />
            <c:set var="currentCount" value="${not empty handCards ? fn:length(handCards) : 0}" />
            
            <%-- スペルカードが残っているか確認 --%>
			<c:set var="hasSpell" value="${false}" />
			
			<c:forEach var="spell" items="${sessionScope.player.spellHand}">
			    <c:if test="${not empty spell}">
			        <c:set var="hasSpell" value="${true}" />
			    </c:if>
			</c:forEach>
			
            <div class="nabe-status-text">
                なべのなかみ ${currentCount}/5 枚です
            </div>
            
            <div class="nabe-pot-container">
                <div class="pot-graphic">
                    <div class="steam"></div>
                    <div class="pot-body">
                        <span class="pot-label">闇鍋</span>
                    </div>
                </div>
            </div>

            <!-- 「食材カードを取る」＆「スペルカードを使う」の2つのボタンエリア -->
            <div class="action-buttons-row">
                <!-- 食材カードを取るボタン -->
                <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get" class="action-form-item">
                    <input type="hidden" name="action" value="food">
                    <button type="submit" class="btn action-btn"
                        <c:if test="${currentCount >= 5}">
                            disabled
                        </c:if>>
                        食材カードを取る
                    </button>
                </form>

                <!-- スペルカードを使うボタン -->
				<c:if test="${hasSpell}">
				    <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get" class="action-form-item">
				        <input type="hidden" name="action" value="spell">
				        <button type="submit" class="btn action-btn"
				            <c:if test="${currentCount >= 5}">
				                disabled
				            </c:if>>
				            スペルカードを使う
				        </button>
				    </form>
				</c:if>
            </div>

            <p class="action-message">
                <c:choose>
                    <c:when test="${not empty message}">${message}</c:when>
                     <c:when test="${not hasSpell}">スペルカードは全て使用済です。</c:when>
                    <c:otherwise>どちらかを選択してください。</c:otherwise>
                </c:choose>
            </p>
        </section>

        <!-- 下段：手札エリア（5枚揃った時点では分類別back画像を表示し、「結果を見る」で表面に切り替え） -->
        <section class="hand-section">
            <div class="hand-header-row">
                <p class="hand-title">手札</p>
            </div>

            <div class="hand-content-row">
                <div class="hand-cards-slot">
                    <c:forEach var="card" items="${handCards}">
                        <div class="hand-card card-item">
                            <c:choose>
                                <%-- 表向きの食材カード --%>
                                <c:when test="${card.visible}">
                                    <img class="card-img" src="${pageContext.request.contextPath}${card.imageUrl}"
                                         alt="${card.name}">
                                    <span class="card-label">${card.name}</span>
                                </c:when>

                                <%-- 裏向きの食材カード --%>
                                <c:otherwise>
                                    <c:forEach var="field" items="${sessionScope.player.foodFields}">
                                        <c:if test="${field.fieldId == card.fieldId}">
                                            <img class="card-img card-back-img" src="${pageContext.request.contextPath}${field.imageUrl}"
                                                 alt="裏向きの食材カード">
                                        </c:if>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:forEach>

                    <c:if test="${currentCount < 5}">
				    	<c:forEach begin="1" end="${5 - currentCount}">
					        <div class="hand-card is-hidden">
					            <div class="card-back-pattern"></div>
					        </div>
					    </c:forEach>
					</c:if>
                </div>
            </div>

            <!-- 「結果を見る」ボタン（押下することでJSにより表面のカード情報に一斉に切り替わる） -->
            <div class="result-button-container" style="margin-top: 15px; text-align: center;">
                <form action="${pageContext.request.contextPath}/result" method="post">
                    <button type="submit"
                            class="btn result-btn"
                            <c:if test="${currentCount != 5}">
                                disabled
                            </c:if>>
                        結果を見る
                    </button>
                </form>
            </div>
        </section>

    </main>

    <!-- JavaScriptファイルの読み込み -->
    <script src="js/script.js"></script>

    <!-- ▼ 設定ポップアップ（モーダル） ▼ -->
    <div id="settings-modal" class="modal" style="display: none;">
        <div class="modal-content">
            <span id="close-modal" class="close-btn">&times;</span>
            <h2>画面設定</h2>
            
            <div class="setting-item">
                <label for="font-size-select">文字の大きさ:</label>
                <select id="font-size-select">
                    <option value="small">小</option>
                    <option value="medium" selected>中（標準）</option>
                    <option value="large">大</option>
                </select>
            </div>

            <div class="setting-item">
                <label for="text-color-picker">文字の色:</label>
                <input type="color" id="text-color-picker" value="#ffffff">
            </div>

            <div class="setting-item">
                <label for="bg-color-picker">背景の色:</label>
                <input type="color" id="bg-color-picker" value="#0b0b0b">
            </div>

            <div class="setting-buttons">
                <button type="button" id="reset-settings" class="btn secondary-btn">リセット</button>
            </div>
        </div>
    </div>
</body>
</html>