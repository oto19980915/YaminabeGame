
package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Player;
import service.GetFood;

@WebServlet("/SelectFoodFieldServlet")
public class SelectFoodFieldServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // 食材フィールド選択画面、ゲーム画面の表示
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Player p = session == null
                ? null
                : (Player) session.getAttribute("player");

        // Playerが存在しない場合はスタート画面へ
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

        String view = request.getParameter("view");

        // 食材取得後にゲーム画面を表示
        if ("game".equals(view)) {

            setGameAttributes(request, p);

            request.getRequestDispatcher("/gameStart.jsp")
                   .forward(request, response);
            return;
        }

        // 食材フィールド選択画面に渡すデータ
        request.setAttribute("Umi", p.getUmi());
        request.setAttribute("Tahata", p.getTahata());
        request.setAttribute("Bokuzyou", p.getBokuzyou());
        request.setAttribute("Mise", p.getMise());

        request.setAttribute("playerHand", p.getFoodHand());

        // selectFoodField.jspへ遷移
        request.getRequestDispatcher("/selectFoodField.jsp")
               .forward(request, response);
    }

    // 選択されたフィールドから食材を取得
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

        // Playerが存在しない場合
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

        // JSPから送信されたフィールドIDを取得
        String parameter = request.getParameter("foodFieldId");

        int foodFieldId;

        try {
            foodFieldId = Integer.parseInt(parameter);

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "食材フィールドIDが不正です");
            return;
        }

        // フィールドIDの範囲チェック
        if (foodFieldId < 1 || foodFieldId > 4) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "存在しない食材フィールドです");
            return;
        }

        // 対象フィールドを取得
        int remaining = switch (foodFieldId) {
            case 1 -> p.getUmi().size();
            case 2 -> p.getTahata().size();
            case 3 -> p.getBokuzyou().size();
            case 4 -> p.getMise().size();
            default -> 0;
        };

        // フィールドが空の場合
        if (remaining == 0) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "選択したフィールドに食材がありません");
            return;
        }

        // 食材を1枚取得
        GetFood getFood = new GetFood();
        getFood.execute(p, foodFieldId);

        // 更新されたPlayerをセッションに保存
        session.setAttribute("player", p);

        // ゲーム画面へリダイレクト
        response.sendRedirect(
            request.getContextPath()
            + "/SelectFoodFieldServlet?view=game");
    }

    // gameStart.jspに必要なデータを設定
    private void setGameAttributes(
            HttpServletRequest request, Player p) {

        request.setAttribute("player", p);

        // 各食材フィールド
        request.setAttribute("umiFieldCards", p.getUmi());
        request.setAttribute("yamaFieldCards", p.getTahata());
        request.setAttribute("farmFieldCards", p.getBokuzyou());
        request.setAttribute("marketFieldCards", p.getMise());

        // 食材手札
        request.setAttribute("playerHand", p.getFoodHand());

        // スペルカード手札
        request.setAttribute("spellHand", p.getSpellHand());

        // 食材フィールド情報
        request.setAttribute("foodFields", p.getFoodFields());
    }
}
