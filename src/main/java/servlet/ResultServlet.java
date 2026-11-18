
package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import beans.Role;
import dao.RoleDao;
import model.Player;
import model.Round;
import model.TargetScore;
import service.RoleService;
import service.ScoreService;

@WebServlet("/result")
public class ResultServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // GET is display-only: allow safe navigation back from the title progress screen.
    // Scores are never recalculated or added to the round on GET.
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Player player = session == null ? null : (Player) session.getAttribute("player");
        if (player == null) {
            response.sendRedirect(request.getContextPath() + "/start.jsp");
            return;
        }
        Integer finalizedRound = (Integer) session.getAttribute("resultFinalizedRound");
        if (session.getAttribute("resultFinalizedPlayer") != player
                || finalizedRound == null || finalizedRound != player.getRoundNo()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "現在のラウンド結果がまだ確定していません");
            return;
        }
        for (Round round : player.getRoundResults()) {
            if (round.getNumber() == finalizedRound) {
                showResult(request, response, round);
                return;
            }
        }
        response.sendError(HttpServletResponse.SC_NOT_FOUND, "ラウンド結果が見つかりません");
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // ① セッションからプレイヤー情報を取得
        HttpSession session = request.getSession(false);

        Player player = (session != null)
                ? (Player) session.getAttribute("player")
                : null;

        // プレイヤー情報がない場合は処理を中止
        if (player == null) {
            response.sendRedirect(
                    request.getContextPath() + "/start");
            return;
        }

        // 開始時に作成したRoundを結果確定時に更新する。
        // 同じPOSTが再送信されても得点を重複確定しない。
        Round round = null;
        if (player.getRoundResults() != null) {
            for (Round candidate : player.getRoundResults()) {
                if (candidate.getNumber() == player.getRoundNo()) {
                    round = candidate;
                    break;
                }
            }
        }
        if (round == null) {
            throw new ServletException("現在のラウンド情報が見つかりません");
        }

        Integer finalizedRound = (Integer) session.getAttribute("resultFinalizedRound");
        if (session.getAttribute("resultFinalizedPlayer") == player
                && finalizedRound != null && finalizedRound == player.getRoundNo()) {
            showResult(request, response, round);
            return;
        }

        if (player.getFoodHand() == null || player.getFoodHand().size() != 5) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "食材カードが5枚になってから結果を確定してください");
            return;
        }

        round.setFoodHand(new ArrayList<>(player.getFoodHand()));

        // ③ 必要なクラスを準備
        RoleDao roleDao = new RoleDao();
        RoleService roleService = new RoleService();
        ScoreService scoreService = new ScoreService();
        TargetScore targetScore = new TargetScore();

        try {

            // ④ DBから役一覧を取得
            List<Role> allRoles =
                    Arrays.asList(roleDao.findAll());

            // ⑤ 食材から成立した役を判定
            List<Role> matchedRoles =
                    roleService.findMatches(
                            round.getFoodHand(),
                            allRoles);

            // ⑥ 成立した役の得点を計算
            int score =
                    scoreService.calculate(matchedRoles);

            // ⑦ ラウンドに成立役と得点を保存
            round.setRoles(
                    new ArrayList<>(matchedRoles));
            round.setScore(score);

            // ⑧ 現在のラウンドの目標点を取得
            int target = targetScore.getTarget(player);
            round.setTarget(target);

            // ⑨ 目標点の達成判定
            boolean passed =
                    scoreService.achieved(score, target);
            round.setPassed(passed);

            // Roundは開始時に登録済みなので、新規追加しない。
            session.setAttribute("resultFinalizedPlayer", player);
            session.setAttribute("resultFinalizedRound", round.getNumber());
            showResult(request, response, round);

        } catch (SQLException e) {

            // DB取得失敗時は処理を中止
            throw new ServletException(
                    "役一覧の取得に失敗しました", e);
        }
    }

    private void showResult(HttpServletRequest request,
                            HttpServletResponse response, Round round)
            throws ServletException, IOException {
        request.setAttribute("round", round);
        request.setAttribute("matchedRoles", round.getRoles());
        request.setAttribute("score", round.getScore());
        request.setAttribute("target", round.getTarget());
        request.setAttribute("passed", round.isPassed());
        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
