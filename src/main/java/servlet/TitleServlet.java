
package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;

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
import model.Player;
import service.TitleService;

@WebServlet("/title")
public class TitleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ① セッションからプレイヤー情報を取得
        HttpSession session = request.getSession(false);

        Player player = (session != null)
                ? (Player) session.getAttribute("player")
                : null;

        // プレイヤー情報がない場合はスタート画面へ
        if (player == null) {
            response.sendRedirect(
                    request.getContextPath() + "/start.jsp");
            return;
        }

        // ② ラウンド結果の存在を確認
        if (player.getRoundResults() == null
                || player.getRoundResults().isEmpty()) {

            throw new ServletException(
                    "ラウンド結果が存在しません");
        }

        // 3ラウンドすべての結果が確定してから称号を表示する。
        Integer finalizedRound = (Integer) session.getAttribute("resultFinalizedRound");
        if (player.getRoundNo() != 3 || session.getAttribute("resultFinalizedPlayer") != player
                || finalizedRound == null || finalizedRound != 3
                || player.getRoundResults().size() != 3) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "3ラウンドの結果確定後に称号を表示してください");
            return;
        }

        // ③ 必要なクラスを準備
        TitleDao titleDao = new TitleDao();
        TitleService titleService = new TitleService();

        try {

            // ④ 終了したラウンドの得点を合計
            int totalScore = titleService.calculate(
                    player.getRoundResults());

            // ⑤ DBから称号一覧を取得
            List<Title> allTitles = Arrays.asList(
                    titleDao.findAll());

            // ⑥ 累積得点から称号を判定
            Title achievedTitle =
                    titleService.achieved(
                            totalScore, allTitles);

            // ⑦ 称号が決定できたか確認
            if (achievedTitle == null) {
                throw new ServletException(
                        "該当する称号がありません");
            }

            // ⑧ プレイヤーに累積得点と称号を保存
            player.setResulttotal(totalScore);
            player.setResulttitle(
                    achievedTitle.getName());
            
            // 同一セッション内で称号画面を更新しても結果を二重保存しない。
            // 保存成功後にのみフラグを設定する。
            synchronized (session) {
                if (session.getAttribute("gameResultSavedPlayer") != player) {
                    Score score = new Score();
                    score.setGameId(UUID.randomUUID().toString());
                    score.setTotalScore(totalScore);
                    score.setTitleId(achievedTitle.getTitleId());
                    score.setCreatedAt(LocalDateTime.now());
                    new ScoreDao().insert(score);
                    session.setAttribute("gameResultSavedPlayer", player);
                }
            }
            

            // ⑨ JSPへ表示情報を渡す
            request.setAttribute(
                    "totalScore", totalScore);

            request.setAttribute(
                    "title", achievedTitle);

            request.setAttribute(
                    "titleName", achievedTitle.getName());

            request.setAttribute(
                    "player", player);

            // ⑩ 称号画面へ遷移
            request.getRequestDispatcher("/title.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            // DBから称号を取得できない場合は処理中止
            throw new ServletException(
                    "称号一覧の取得に失敗しました", e);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // POSTでも同じ称号判定処理を実行
        doGet(request, response);
    }
}
