<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>闇鍋～YAMINABE～ゲーム - スペルカード選択</title>
    <!-- CSSファイルの読み込み -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/style01.css">
    <style>
        /* SelectSpell.jpgのイメージに合わせた緑色のポップアップバナー用スタイル */
        .spell-confirm-banner {
            position: absolute;
            top: 35%;
            right: 5%;
            background-color: #8bc34a;
            color: #000000;
            padding: 20px 25px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.8);
            width: 380px;
            z-index: 100;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 12px;
            font-weight: bold;
        }
        .spell-cards-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin: 5px 0;
        }
        .spell-card-option {
            background-color: #707070;
            width: 70px;
            height: 90px;
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            position: relative;
        }
        .spell-card-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }
        .spell-card-option input[type="radio"]:checked + .spell-card-inner {
            border: 2px solid #ffffff;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.9);
            border-radius: 4px;
        }
        .spell-card-inner {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 4px;
            color: #ffffff;
            font-size: 0.85rem;
        }
        .spell-desc-text {
            font-size: 0.9rem;
            text-align: center;
            color: #111111;
        }
        .spell-hint-text {
            font-size: 0.8rem;
            color: #222222;
        }
        .spell-use-btn {
            background-color: #333333;
            color: #ffffff;
            padding: 8px 25px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        .spell-use-btn:hover {
            background-color: #444444;
        }
    </style>
</head>
<body>

    <!-- 背景のイラスト -->
    <div class="nabe-image-wrap">
        <img src="/img/room.jpg" alt="部屋の背景画像" class="nabe-img">
    </div>

    <!-- 画面上部の共通レイアウト（あそびかた・設定） -->
    <header class="game-header">
        <nav class="common-nav">
            <a href="howto.html" class="nav-link" target="_blank" rel="noopener noreferrer">あそびかた</a>
            <span class="nav-separator">|</span>
            <a href="#" id="settings-link" class="nav-link">設定</a>
        </nav>
    </header>

    <!-- メインコンテンツ -->
    <main class="game-container">
        
        <!-- 上段：食材フィールド一覧 -->
        <section class="foodfield-section" style="opacity: 0.5;">
            <p class="field-title">食材フィールド</p>
            <div class="field-cards-container">
                <div class="field-card"><span class="field-name">海</span></div>
                <div class="field-card"><span class="field-name">山</span></div>
                <div class="field-card"><span class="field-name">牧場</span></div>
                <div class="field-card"><span class="field-name">市場</span></div>
            </div>
        </section>

        <!-- 中段：なべエリア ＆ スペルカード選択ポップアップ -->
        <section class="nabe-center-section" style="position: relative; width: 100%;">
            <div class="nabe-status-text">なべのなかみ ${not empty playerHand ? fn:length(playerHand) : '2'}/5</div>
            
            <div class="nabe-pot-container">
                <div class="pot-graphic">
                    <div class="steam"></div>
                    <div class="pot-body">
                        <span class="pot-label">闇鍋</span>
                    </div>
                </div>
            </div>

            <!-- ▼ SelectSpell.jpgのイメージを再現した緑色のポップアップバナー（仕様書対応） ▼ -->
            <div class="spell-confirm-banner">
                <div class="spell-desc-text">※ ここにスペルカードの説明 ※</div>
                
                <form action="${pageContext.request.contextPath}/ActionSpellcardServlet" method="post" id="spell-form">
                    <div class="spell-cards-container">
                        <c:choose>
                            <c:when test="${not empty spellHand}">
                                <c:forEach var="spell" items="${spellHand}" varStatus="status">
                                    <label class="spell-card-option">
                                        <input type="radio" name="spellID" value="${status.index}" ${status.first ? 'checked' : ''}>
                                        <div class="spell-card-inner">
                                            <span>${spell.name}</span>
                                        </div>
                                    </label>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <!-- 仕様書（セクション3）に沿ったデフォルトのダミー選択肢 -->
                                <label class="spell-card-option">
                                    <input type="radio" name="spellID" value="0" checked>
                                    <div class="spell-card-inner"><span>Spell 0</span></div>
                                </label>
                                <label class="spell-card-option">
                                    <input type="radio" name="spellID" value="1">
                                    <div class="spell-card-inner"><span>Spell 1</span></div>
                                </label>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <div class="spell-hint-text">(カードをクリックして選択)</div>
                    
                    <div style="margin-top: 8px; text-align: center;">
                        <button type="submit" class="btn spell-use-btn">使う</button>
                    </div>
                </form>
            </div>

            <p class="action-message">
                スペルカードを選択してください。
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
                                    <img src="${pageContext.request.contextPath}${card.emoji}" alt="${card.name}">
                                    <span>${card.name}</span>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                            <div class="card-slot"></div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- スペルカードを使うボタン -->
                <div class="spell-btn-area">
                    <button type="button" class="btn spell-btn" id="use-spell-btn" style="background-color: #555555;">スペルカード<br>を使う</button>
                </div>
            </div>
        </section>

    </main>

    <!-- JavaScriptファイルの読み込み -->
    <script src="/js/script.js"></script>

    <!-- ▼ 設定モーダルウィンドウ ▼ -->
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