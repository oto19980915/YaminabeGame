
package servlet;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import beans.FoodCard;
import beans.SpellCard;
import dao.FoodCardDao;
import model.Player;
import service.EraseSpellcard;
import service.GetFood;

@WebServlet("/ActionSpellcardServlet")
public class ActionSpellcardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // スペルカード選択画面の表示
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Player p = session == null
                ? null
                : (Player) session.getAttribute("player");

        if (p == null) {
            response.sendRedirect(
                    request.getContextPath() + "/start.jsp");
            return;
        }

        // 手札が5枚以上の場合はアクションを禁止
        if (p.getFoodHand().size() >= 5) {
            response.sendRedirect(
                request.getContextPath() + "/gameStart.jsp");
            return;
        }
        
        // スペルカード手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        // ID=1のスペルに設定された食材名を取得
        String targetFoodName = null;

        for (SpellCard spell : spellHand) {

            if (spell != null && spell.getSpellId() == 1) {

                int foodId = spell.getFoodId();

                try {
                    FoodCardDao foodCardDao = new FoodCardDao();
                    FoodCard[] foodCards = foodCardDao.findAll();

                    for (FoodCard food : foodCards) {

                        if (food.getFoodId() == foodId) {
                            targetFoodName = food.getName();
                            break;
                        }
                    }

                } catch (Exception e) {
                    throw new ServletException(
                        "スペル対象の食材名取得に失敗しました", e
                    );
                }

                break;
            }
        }

        // JSPへ渡す
        request.setAttribute("spellHand", spellHand);
        request.setAttribute("playerHand", p.getFoodHand());
        request.setAttribute("targetFoodName", targetFoodName);

        // selectSpell.jspへ遷移
        request.getRequestDispatcher("/selectSpell.jsp")
               .forward(request, response);
    }

    // 選択されたスペルカードを使用
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        Player p = session == null
                ? null
                : (Player) session.getAttribute("player");

        // 一応、Playerが空っぽの時はstart.jspに戻る
        if (p == null) {
            response.sendRedirect(
                    request.getContextPath() + "/start.jsp");
            return;
        }
        
        // 手札が5枚以上の場合はアクションを禁止
        if (p.getFoodHand().size() >= 5) {
            response.sendRedirect(
                request.getContextPath() + "/gameStart.jsp");
            return;
        }

        // 選択されたスペルカードIDを取得
        String parameter = request.getParameter("spellID");

        int spellCardId;

        try {
            spellCardId = Integer.parseInt(parameter);

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "スペルカードIDが不正です");
            return;
        }

        // スペルカード手札を取得
        ArrayList<SpellCard> spellHand = p.getSpellHand();

        // 選択されたカードを探す
        SpellCard selectedCard = null;

        for (SpellCard card : spellHand) {

            if (card != null
                    && card.getSpellId() == spellCardId) {

                selectedCard = card;
                break;
            }
        }
        // 選択したカードが手札にない場合
        if (selectedCard == null) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "選択されたスペルカードがありません");
            return;
        }

        // 対応しているスペルIDを確認
        if (spellCardId != 0 && spellCardId != 1) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "未対応のスペルカードです");
            return;
        }

        // スペル効果の適用
        if (spellCardId == 0) {

            // ID=0の効果は既存の
            // EraseSpellcard側の実装に従う

        } else if (spellCardId == 1) {

            // スペルで指定された食材IDを取得
            int foodId = selectedCard.getFoodId();

            // 指定食材をフィールドから取得
            GetFood getFood = new GetFood();
            getFood.executeByFoodId(p, foodId);
        }

     // スペルカードの使用・削除
        EraseSpellcard eraseSpellcard =
                new EraseSpellcard();

        boolean success = eraseSpellcard.execute(p, spellCardId);

        // スペル0が使用できなかった場合
        if (!success && spellCardId == 0) {

            request.setAttribute("message",
                    "裏向きの食材カードがありません");

            doGet(request, response);
            return;
        }

        // 更新されたPlayerをセッションに保持
        session.setAttribute("player", p);

        // 食材フィールド選択画面へ遷移
        response.sendRedirect(
                request.getContextPath()
                + "/SelectFoodFieldServlet");
    }
}

