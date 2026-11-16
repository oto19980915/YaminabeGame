
package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.MakeFoodField;
import model.Player;
import model.TehudaSetup;

@WebServlet("/GameStartServlet")
public class GameStartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // セッションを取得
        HttpSession session = request.getSession();

        // リクエストの種類を取得
        String action = request.getParameter("action");

        try {

            Player player;

            TehudaSetup tehudaSetup =
                    new TehudaSetup();

            MakeFoodField makeFoodField =
                    new MakeFoodField();

            // ① 新しくゲームを開始する場合
            if ("newGame".equals(action)) {

                // 新しいPlayerを作成
                player = new Player();

                // ゲーム開始時の手札を初期化
                tehudaSetup.startGame(player);

            // ② 次のラウンドを開始する場合
            } else if ("nextRound".equals(action)) {

                // セッションから既存Playerを取得
                player = (Player)
                        session.getAttribute("player");

                // Playerが存在しない場合
                if (player == null) {
                    response.sendRedirect(
                        request.getContextPath()
                        + "/start.jsp"
                    );
                    return;
                }

                // 第3ラウンド終了後は開始しない
                if (player.getRoundNo() >= 3) {
                    response.sendRedirect(
                        request.getContextPath()
                        + "/result.jsp"
                    );
                    return;
                }

            } else {
                // 不正なリクエスト
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "不正なゲーム開始リクエストです"
                );
                return;
            }

            // ③ 食材フィールドを作成し直す
            makeFoodField.execute(player);

            // ④ ラウンド開始処理
            tehudaSetup.startRound(player, null);


            // ⑤ Player情報をセッションに保存
            session.setAttribute("player", player);
            

            // ⑥ JSP表示用の食材フィールドを設定
            request.setAttribute("umiFieldCards", player.getUmi());
            request.setAttribute("yamaFieldCards", player.getTahata());
            request.setAttribute("farmFieldCards", player.getBokuzyou());
            request.setAttribute("marketFieldCards", player.getMise());
            request.setAttribute("foodFields", player.getFoodFields());
            // ⑦ JSP表示用の手札を設定
            request.setAttribute("playerHand", player.getFoodHand());
            request.setAttribute("spellHand", player.getSpellHand());

            // ⑧ GameStart.jspへ遷移
            request.getRequestDispatcher("/GameStart.jsp")
                   .forward(request, response);


            // ⑨ GameStart.jspへ遷移
            request.getRequestDispatcher("/GameStart.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                "ゲーム開始処理でエラーが発生しました", e
            );
        }
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // GETでゲーム状態が変更されることを防ぐ
        response.sendError(
            HttpServletResponse.SC_METHOD_NOT_ALLOWED
        );
    }
}
