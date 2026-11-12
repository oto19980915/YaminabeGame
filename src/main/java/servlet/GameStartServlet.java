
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

        try {

            // ① プレイヤー情報を作成
            Player player = new Player();

            // ② 食材フィールドを作成
            MakeFoodField makeFoodField =
                    new MakeFoodField();

            makeFoodField.execute(player);

            // ③ ゲーム開始時の手札を初期化
            TehudaSetup tehudaSetup =
                    new TehudaSetup();
            

            tehudaSetup.startGame(player);

            // ④ 1ラウンド目の開始処理
            tehudaSetup.startRound(player, null);

            // ⑤ Player情報をセッションに保存
            HttpSession session = request.getSession();

            session.setAttribute("player", player);

            // ⑥ ゲーム開始画面へ遷移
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

        doPost(request, response);
    }
}

