
package servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import beans.Score;
import beans.Title;
import dao.ScoreDao;
import dao.TitleDao;

/** スタート画面の表示と、DBに記録された最高スコア・称号の取得。 */
@WebServlet("/start")
public class GameServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 新規ゲーム開始前に前回のプレイヤーを破棄する
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute("player");
        }

        try {
            Score best = new ScoreDao().findBestScore();

            int bestScore = 0;
            String bestTitle = "";

            if (best != null) {
                bestScore = best.getTotalScore();
                int titleId = best.getTitleId();

                for (Title title : new TitleDao().findAll()) {
                    if (title.getTitleId() == titleId) {
                        bestTitle = title.getName();
                        break;
                    }
                }
            }

            request.setAttribute("bestScore", bestScore);
            request.setAttribute("bestTitle", bestTitle);

            request.getRequestDispatcher("/start.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                    "最高スコア・称号の取得に失敗しました", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
