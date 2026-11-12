<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="ja">

    <head>
        <meta charset="UTF-8">
        <title>闇鍋～YAMINABE～ゲーム</title>
        <!-- CSSファイルの読み込み -->
　　<link rel="stylesheet" href="CSS/style01.css">
    </head>

    <body>

        <!-- 画面上部の共通レイアウト（あそびかた・設定） -->
        <header class="game-header">
            <nav class="common-nav">
                <a href="howto.jsp" class="nav-link">あそびかた</a>
                <span class="nav-separator">|</span>
                <!-- JavaScriptで別ウィンドウを開く設定リンク -->
                <a href="#" id="settings-link" class="nav-link">設定</a>
            </nav>
        </header>

        <!-- メインコンテンツ -->
        <main class="game-container">
            <h1 class="game-title">闇鍋ゲーム</h1>

            <!-- 鍋のイラスト -->
            <div class="nabe-image-wrap">
                <img src="img/back.jpg" alt="闇鍋のイラスト" class="nabe-img">
            </div>

            <!-- スコア・称号エリア -->
            <div class="score-area">
                <p class="score-text">ベストスコア ： <span>〇〇</span> 点</p>
                <p class="score-text">称 号 ： <span>孤高の鍋奉行</span></p>
            </div>

            <!-- ボタンエリア -->
            <div class="button-area">
   <!-- ゲーム開始 -->
    <form action="<%= request.getContextPath() %>/GameStartServlet"
          method="post">

        <input type="hidden"
               name="action"
               value="newGame">

        <button type="submit" class="btn primary-btn">
            はじめる
        </button>

    </form>

    <!-- あそびかた -->
    <button type="button"
            class="btn secondary-btn"
            onclick="location.href='howto.jsp'">
        あそびかた
    </button>
            </div>
        </main>

        <!-- JavaScriptファイルの読み込み -->
        <script src="script.js"></script>
    </body>

    </html>