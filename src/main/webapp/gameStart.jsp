<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>闇鍋～YAMINABE～ゲーム</title>
    <!-- CSSファイルの読み込み（コンテキストパスを追加して確実に読み込ませる） -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style02.css">
</head>
<body>

    <!-- 画面上部の共通レイアウト（ラウンド数、目標スコア、あそびかた・設定） -->
    <header class="game-header">
        <div class="header-left" style="position: absolute; left: 30px; top: 15px;">
            <span class="round-display">ラウンド数 ${not empty roundCount ? roundCount : '1/3'}</span>
            <span class="target-score" style="margin-left: 20px;">目標スコア ${not empty targetScore ? targetScore : 'OO'}点</span>
        </div>
        <nav class="common-nav">
            <a href="howto.html" class="nav-link" target="_blank" rel="noopener noreferrer">あそびかた</a>
            <span class="nav-separator">|</span>
            <!-- JavaScriptで別ウィンドウを開く設定リンク -->
            <a href="#" id="settings-link" class="nav-link">設定</a>
        </nav>
    </header>

    <!-- 背景のイラスト -->
    <div class="nabe-image-wrap">
        <img src="${pageContext.request.contextPath}/img/room.jpg" alt="部屋の背景画像" class="nabe-img">
    </div>

    <main class="game-container">
        
        <!-- 上段：食材フィールドの4分類表示（この時点では選択しない） -->
        <section class="foodfield-section">
            <p class="field-title">食材フィールド</p>
            <div class="field-cards-container">
                <!-- 海 -->
                <div class="field-card">
                    <span class="field-name">海</span>
                    <img src="${pageContext.request.contextPath}${not empty umiFieldCards ? umiFieldCards[0].imageUrl : 'img/default_card.png'}" alt="海">
                    <span class="card-count">残: ${not empty umiFieldCards ? umiFieldCards.size() : '0'}枚</span>
                </div>
                <!-- 田畑 -->
                <div class="field-card">
                    <span class="field-name">田畑</span>
                    <img src="${pageContext.request.contextPath}${not empty yamaFieldCards ? yamaFieldCards[0].imageUrl : 'img/default_card.png'}" alt="田畑">
                    <span class="card-count">残: ${not empty yamaFieldCards ? yamaFieldCards.size() : '0'}枚</span>
                </div>
                <!-- 牧場 -->
                <div class="field-card">
                    <span class="field-name">牧場</span>
                    <img src="${pageContext.request.contextPath}${not empty farmFieldCards ? farmFieldCards[0].imageUrl : 'img/default_card.png'}" alt="牧場">
                    <span class="card-count">残: ${not empty farmFieldCards ? farmFieldCards.size() : '0'}枚</span>
                </div>
                <!-- 店 -->
                <div class="field-card">
                    <span class="field-name">店</span>
                    <img src="${pageContext.request.contextPath}${not empty marketFieldCards ? marketFieldCards[0].imageUrl : 'img/default_card.png'}" alt="店">
                    <span class="card-count">残: ${not empty marketFieldCards ? marketFieldCards.size() : '0'}枚</span>
                </div>
            </div>
        </section>

        <!-- 中段：なべエリア ＆ アクション選択ボタン（参考画像レイアウト準拠） -->
        <section class="nabe-center-section">
            <div class="nabe-status-text">なべのなかみ ${fn:length(playerHand)}/5 枚です</div>
            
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
                <!-- 食材カードを取るボタン (SelectActionServletへ action=food を送信) -->
                <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get" class="action-form-item">
                    <input type="hidden" name="action" value="food">
                    <button type="submit" class="btn action-btn">食材カードを取る</button>
                </form>

                <!-- スペルカードを使うボタン (SelectActionServletへ action=spell を送信) -->
                <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get" class="action-form-item">
                    <input type="hidden" name="action" value="spell">
                    <button type="submit" class="btn action-btn">スペルカードを使う</button>
                </form>
            </div>

            <p class="action-message">
                <c:choose>
                    <c:when test="${not empty message}">${message}</c:when>
                    <c:otherwise>どちらかを選択してください。</c:otherwise>
                </c:choose>
            </p>
        </section>

        <!-- 下段：手札エリア -->
        <section class="hand-section">
            <div class="hand-header-row">
                <p class="hand-title">手札</p>
            </div>

            <div class="hand-content-row">
                <div class="hand-cards-slot">
                    <c:choose>
                        <c:when test="${not empty playerHand}">
                            <c:forEach var="card" items="${playerHand}">
                                <div class="hand-card">
                                    <img src="${pageContext.request.contextPath}${card.imageUrl}" alt="${card.name}">
                                    <span>${card.name}</span>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <!-- 5枚分のプレースホルダー（空スロット） -->
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                        </c:otherwise>
                    </c:choose>
                    <c:forEach begin="1" end="${5 - fn:length(playerHand)}">
                        <div class="card-slot"></div>
                    </c:forEach>
                </div>
            </div>
        </section>

    </main>

    <!-- JavaScriptファイルの読み込み -->
    <script src="${pageContext.request.contextPath}/js/script.js"></script>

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