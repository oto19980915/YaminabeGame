<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>闇鍋～YAMINABE～ゲーム</title>
<!-- CSSファイルの読み込み -->
<link rel="stylesheet" href="css/style02.css">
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


    <!-- メインコンテンツ -->
        
    <!-- 背景のイラスト -->
    <div class="nabe-image-wrap">
    <img src="img/room.jpg" alt="部屋の背景画像" class="nabe-img">
    </div>


    <main class="game-container">
        
        <!-- 上段：食材フィールド一覧 (① 分類選択) -->
        <section class="foodfield-section">
            <p class="field-title">食材フィールド</p>
            
            <!-- フォームによるフィールド選択：選択後にSelectFoodField.jspへ遷移させるサーブレットへ送信 -->
            <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get" class="field-form">
                <input type="hidden" name="action" value="food">

                <div class="field-cards-container">
                    <!-- 海フィールド -->
                    <label class="field-card-label">
                        <input type="radio" name="fieldType" value="umi">
                        <div class="field-card">
                            <span class="field-name">海</span>
                            <img src="${pageContext.request.contextPath}${umiFieldCards[0].imageUrl}" alt="海">
                            <span class="card-count">残: ${umiFieldCards.size()}枚</span>
                        </div>
                    </label>

                    <!-- 山フィールド -->
                    <label class="field-card-label">
                        <input type="radio" name="fieldType" value="tahata">
                        <div class="field-card">
                            <span class="field-name">田畑</span>
                            <img src="${pageContext.request.contextPath}${yamaFieldCards[0].imageUrl}" alt="田畑">
                            <span class="card-count">残: ${yamaFieldCards.size()}枚</span>
                        </div>
                    </label>

                    <!-- 牧場フィールド -->
                    <label class="field-card-label">
                        <input type="radio" name="fieldType" value="farm">
                        <div class="field-card">
                            <span class="field-name">牧場</span>
                            <img src="${pageContext.request.contextPath}${farmFieldCards[0].imageUrl}" alt="牧場">
                            <span class="card-count">残: ${farmFieldCards.size()}枚</span>
                        </div>
                    </label>

                    <!-- 市場フィールド -->
                    <label class="field-card-label">
                        <input type="radio" name="fieldType" value="market" required>
                        <div class="field-card">
                            <span class="field-name">店</span>
                            <img src="${pageContext.request.contextPath}${marketFieldCards[0].imageUrl}" alt="店">
                            <span class="card-count">残: ${marketFieldCards.size()}枚</span>
                        </div>
                    </label>
                </div>

                <div class="submit-area">
                    <button type="submit" class="btn take-btn">食材を取る</button>
                </div>
            </form>
        </section>

        <!-- 中段：なべエリア ＆ メッセージ -->
        <section class="nabe-center-section">
            <div class="nabe-status-text">なべのなかみ ${fn:length(playerHand)}/5</div>
            
            <div class="nabe-pot-container">
                <div class="pot-graphic">
                    <div class="steam"></div>
                    <div class="pot-body">
                        <span class="pot-label">闇鍋</span>
                    </div>
                </div>
            </div>

            <p class="action-message">
                <c:choose>
                    <c:when test="${not empty message}">${message}</c:when>
                    <c:otherwise>フィールドから食材を選択してください。</c:otherwise>
                </c:choose>
            </p>
        </section>

        <!-- 下段：手札エリア (③ 手札が置かれる) -->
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
                            <!-- 5枚に満たない分のプレースホルダー（空スロット）表示 -->
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                        </c:otherwise>
                    </c:choose>
                    <!-- 実際に手札が1枚以上あり、5枚未満の場合の空スロット埋め（必要に応じて動的に制御も可能） -->
                    <c:forEach begin="1" end="${5 - fn:length(playerHand)}">
                        <div class="card-slot"></div>
                    </c:forEach>
                </div>

                <!-- スペルカードを使うボタン -->
                <div class="spell-btn-area">
                    <form action="${pageContext.request.contextPath}/SelectActionServlet" method="get">
                        <input type="hidden" name="action" value="spell">
                        <button type="submit" class="btn spell-btn" id="use-spell-btn">スペルカード<br>を使う</button>
                    </form>
                </div>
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
            SelectActionServlet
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
                <button type="button" id="reset-settings" class="btn secondary-btn">リセットあ</button>
            </div>
        </div>
    </div>
</body>
</html>