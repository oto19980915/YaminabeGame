<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
    <!DOCTYPE html>
    <html lang="ja">

    <head>
        <meta charset="UTF-8">
        <title>闇鍋～YAMINABE～ゲーム</title>
        <!-- ファビコン表示-->
        <link rel="icon" href="img/yami_ico.png">
        <!-- CSSファイルの読み込み -->
　　<link rel="stylesheet" href="css/style01.css">
    </head>

    <body>
    
    <!-- ▼ 襖（ふすま）が開くアニメーション用エフェクト要素（ここに追加） ▼ -->
    <div id="fusumaContainer" class="door-container">
        <div class="door-left"></div>
        <div class="door-right"></div>
    </div>
    
    
        <!-- 画面上部の共通レイアウト（あそびかた・設定） -->
        <header class="game-header">
            <nav class="common-nav">
                <a href="tutorial.html" class="nav-link" target="_blank" >あそびかた</a>
                <span class="nav-separator">|</span>
                <!-- JavaScriptで別ウィンドウを開く設定リンク -->
                <a href="#" id="settings-link" class="nav-link" target="_blank" >設定</a>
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
			    <p class="score-text">
			        ベストスコア ： <span>${bestScore}</span> 点
			    </p>
			    <p class="score-text">
			        称 号 ： <span>${bestTitle}</span>
			    </p>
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
          onclick="window.open('tutorial.html', '_blank')">
      あそびかた
  </button>
            </div>
        </main>

    <!-- JavaScriptファイルの読み込み -->
    <script src="js/script.js"></script>

   <!-- ▼ ここから設定ポップアップ（モーダル）の追加 ▼ -->
    <div id="settings-modal" class="modal" style="display: none;">
        <div class="modal-content">
            <span id="close-modal" class="close-btn">&times;</span>
            <h2>画面設定</h2>
            
            <div class="setting-item">
                <label for="font-size-range">文字の大きさ:</label>
                <select id="font-size-select">
                    <option value="small">小</option>
                    <option value="medium" selected>中（標準）</option>
                    <option value="large">大</option>
                </select>
            </div>

            <div class="setting-item">
                <label for="text-color-picker">文字の色:</label>
                <input type="color" id="text-color-picker" value="#333333">
            </div>

            <div class="setting-item">
                <label for="bg-color-picker">背景の色:</label>
                <input type="color" id="bg-color-picker" value="#ffffff">
            </div>

            <div class="setting-buttons">
                <button type="button" id="reset-settings" class="btn secondary-btn">リセット</button>
            </div>
        </div>
    </div>
  <!-- ▲ ここまで追加 ▲ -->
</body>
</html>
