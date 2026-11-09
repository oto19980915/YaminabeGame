/* 闇鍋カードゲーム - 共通スクリプト */


document.addEventListener('DOMContentLoaded', () => {
    const settingsLink = document.getElementById('settings-link');

    if (settingsLink) {
        settingsLink.addEventListener('click', (event) => {
            event.preventDefault(); // ページ内リンクジャンプの防止
            
            // 別ウィンドウ（ポップアップ）のオプション設定
            const width = 450;
            const height = 500;
            const left = (window.innerWidth - width) / 2 + window.screenX;
            const top = (window.innerHeight - height) / 2 + window.screenY;
            
            const windowFeatures = `width=${width},height=${height},left=${left},top=${top},scrollbars=yes,resizable=yes`;
            
            // 設定画面用の別ウィンドウを開く（※ "settings.jsp" などは今後作成するファイル名に合わせて変更可能です）
            const settingsWindow = window.open('settings.jsp', 'YaminabeSettings', windowFeatures);
            
            if (window.focus) {
                settingsWindow.focus();
            }
        });
    }
});