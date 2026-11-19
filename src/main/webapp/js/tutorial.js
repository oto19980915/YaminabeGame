
document.addEventListener("DOMContentLoaded", () => {

    // タブと各セクションを取得
    const tabs = document.querySelectorAll(".tutorial-tab");
    const sections = document.querySelectorAll(".tutorial-section");

    // タブの選択状態を変更
    function setActiveTab(targetId) {

        tabs.forEach(tab => {
            const isActive = tab.getAttribute("href") === "#" + targetId;

            tab.classList.toggle("active", isActive);

            if (isActive) {
                tab.setAttribute("aria-current", "location");
            } else {
                tab.removeAttribute("aria-current");
            }
        });
    }


    // タブクリック時の処理
    tabs.forEach(tab => {

        tab.addEventListener("click", event => {

            const targetId = tab.getAttribute("href").substring(1);
            const targetSection = document.getElementById(targetId);

            if (!targetSection) return;

            event.preventDefault();

            // URLのハッシュを変更
            history.pushState(null, "", "#" + targetId);

            // 対象セクションへ移動
            targetSection.scrollIntoView({
                behavior: "smooth",
                block: "start"
            });

            setActiveTab(targetId);
        });

    });


    // スクロール位置に応じてタブを自動切り替え
    const observer = new IntersectionObserver(entries => {

        const visibleSections = entries
            .filter(entry => entry.isIntersecting)
            .sort((a, b) => {
                return b.intersectionRatio - a.intersectionRatio;
            });

        if (visibleSections.length > 0) {
            setActiveTab(visibleSections[0].target.id);
        }

    }, {
        root: null,
        rootMargin: "-120px 0px -55% 0px",
        threshold: [0, 0.1, 0.25, 0.5]
    });


    // 各セクションを監視
    sections.forEach(section => {
        observer.observe(section);
    });


    // ページトップへ戻る
    const backToTop = document.getElementById("backToTop");

    if (backToTop) {

        backToTop.addEventListener("click", event => {

            event.preventDefault();

            history.replaceState(
                null,
                "",
                window.location.pathname + window.location.search
            );

            window.scrollTo({
                top: 0,
                behavior: "smooth"
            });

            setActiveTab("intro");
        });

    }


    // URLにハッシュがある場合の初期表示
    const initialHash = window.location.hash;

    if (initialHash) {

        const initialSection = document.querySelector(initialHash);

        if (initialSection && initialSection.classList.contains("tutorial-section")) {

            setActiveTab(initialSection.id);

            requestAnimationFrame(() => {
                initialSection.scrollIntoView({
                    behavior: "instant",
                    block: "start"
                });
            });
        }
    }

});
