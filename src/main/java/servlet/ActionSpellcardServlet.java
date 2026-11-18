package servlet;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import beans.SpellCard;
import model.Player;
import service.EraseSpellcard;
import service.GetFood;

@WebServlet("/ActionSpellcardServlet")
public class ActionSpellcardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    // スペルカード選択画面の表示
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // スペルカードの手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        // JSPへ渡す
        request.setAttribute("spellHand", spellHand);

        // スペルカード選択画面へ遷移
        request.getRequestDispatcher("/selectSpell.jsp")
               .forward(request, response);
	}

    // 選択したスペルカードを使用
    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // 選択されたスペルカードIDを取得
        int spellCardId = Integer.parseInt(
                request.getParameter("spellID"));

        // スペルカードの手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        // 選択されたスペルカードを探す
        SpellCard selectedCard = null;

        for (SpellCard card : spellHand) {

            if (card != null && card.getSpellId() == spellCardId) {
                selectedCard = card;
                break;
            }
        }

        // 選択されたカードが存在する場合
        if (selectedCard != null) {

            EraseSpellcard eraseSpellcard = new EraseSpellcard();

            // spellIDが0の場合
            if (spellCardId == 0) {

                // Visible変更とスペルカードの使用済み処理
                eraseSpellcard.execute(p, spellCardId);

                // 食材フィールド選択画面へ遷移
                response.sendRedirect(
                        request.getContextPath()
                        + "/SelectFoodFieldServlet");
                return;
            }

            // spellIDが1の場合
            if (spellCardId == 1) {

                // スペルカードに設定された食材IDを取得
                int foodId = selectedCard.getFoodId();

                // 指定された食材を取得
                GetFood getFood = new GetFood();
                getFood.executeByFoodId(p, foodId);

                // スペルカードを使用済みにする
                eraseSpellcard.execute(p, spellCardId);
                
                // 食材カードを追加取得せずゲーム画面に戻る
                response.sendRedirect(
                        request.getContextPath()
                        + "/gameStart.jsp");
            }
                        
        }

	}

}
