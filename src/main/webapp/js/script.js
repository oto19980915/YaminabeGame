document.addEventListener('DOMContentLoaded', () => {
    // 1. 襖（ふすま）を開くアニメーション処理
    const fusuma = document.getElementById('fusumaContainer');
    if (fusuma) {
        // わずかに遅延させてから開くと、最初に「暗闇」が一瞬見えて効果的です
        setTimeout(() => {
            fusuma.classList.add('open');
        }, 300);
    }

    // 2. 設定モーダル関連の処理
    const settingsLink = document.getElementById('settings-link');
    const settingsModal = document.getElementById('settings-modal');
    const closeModal = document.getElementById('close-modal');

    const fontSizeSelect = document.getElementById('font-size-select');
    const textColorPicker = document.getElementById('text-color-picker');
    const bgColorPicker = document.getElementById('bg-color-picker');
    const resetSettingsBtn = document.getElementById('reset-settings');

    if (settingsLink && settingsModal) {
        // 「設定」リンクをクリックしたらポップアップを表示
        settingsLink.addEventListener('click', (e) => {
            e.preventDefault();
            settingsModal.style.display = 'flex';
        });
    }

    if (closeModal && settingsModal) {
        // 閉じるボタンをクリックしたらポップアップを非表示
        closeModal.addEventListener('click', () => {
            settingsModal.style.display = 'none';
        });
    }

    window.addEventListener('click', (e) => {
        if (e.target === settingsModal) {
            settingsModal.style.display = 'none';
        }
    });

    // 3. 文字の大きさ変更
    if (fontSizeSelect) {
        fontSizeSelect.addEventListener('change', (e) => {
            const sizeType = e.target.value;
            let scale = '16px'; // 標準

            if (sizeType === 'small') {
                scale = '12px';
            } else if (sizeType === 'medium') {
                scale = '16px';
            } else if (sizeType === 'large') {
                scale = '28px';
            }

            document.body.style.fontSize = scale;
            
            const targets = document.querySelectorAll('.game-title, .score-text, .nav-link, .btn');
            targets.forEach(el => {
                if (el.classList.contains('game-title')) {
                    if (sizeType === 'small') el.style.fontSize = '20px';
                    if (sizeType === 'medium') el.style.fontSize = '32px';
                    if (sizeType === 'large') el.style.fontSize = '48px';
                } else {
                    el.style.fontSize = scale;
                }
            });
        });
    }

    // 4. 文字の色変更
    if (textColorPicker) {
        textColorPicker.addEventListener('input', (e) => {
            document.body.style.color = e.target.value;
        });
    }

    // 5. 背景・画面の色変更
    if (bgColorPicker) {
        bgColorPicker.addEventListener('input', (e) => {
            document.body.style.backgroundColor = e.target.value;
        });
    }

    // 6. リセットボタン
    if (resetSettingsBtn) {
        resetSettingsBtn.addEventListener('click', () => {
            document.body.style.fontSize = '';
            document.body.style.color = '';
            document.body.style.backgroundColor = '';

            const targets = document.querySelectorAll('.game-title, .score-text, .nav-link, .btn');
            targets.forEach(el => {
                el.style.fontSize = '';
            });

            if (fontSizeSelect) fontSizeSelect.value = 'medium';
            if (textColorPicker) textColorPicker.value = '#333333';
            if (bgColorPicker) bgColorPicker.value = '#ffffff';
        });
    }

    // 7. 「結果を見る」ボタン押下時のカード裏面 → 表面（カード画像・名称）への切り替え処理
    const revealResultsBtn = document.getElementById('reveal-results-btn');
    if (revealResultsBtn) {
        revealResultsBtn.addEventListener('click', () => {
            const cardItems = document.querySelectorAll('.card-item');
            cardItems.forEach(item => {
                const frontImgUrl = item.getAttribute('data-card-front');
                const cardName = item.getAttribute('data-card-name');
                const imgElement = item.querySelector('img');
                const textElement = item.querySelector('span');

                if (imgElement && frontImgUrl) {
                    // 画像を表面（/img/cards/...）に切り替え
                    imgElement.src = frontImgUrl;
                }
                if (textElement && cardName) {
                    // カード名テキストを設定して表示
                    textElement.textContent = cardName;
                    textElement.style.display = 'block';
                }
            });
            // ボタンを無効化
            revealResultsBtn.disabled = true;
            revealResultsBtn.style.opacity = '0.5';
            revealResultsBtn.style.cursor = 'not-allowed';
        });
    }
});