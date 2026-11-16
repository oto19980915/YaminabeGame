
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

        // ② 今回のラウンド結果を作成
        Round round = new Round();
        round.setNumber(player.getRoundNo());

        // 食材手札をコピーして保存
        round.setFoodHand(
                new ArrayList<>(player.getFoodHand()));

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

            // ⑩ プレイヤーにラウンド結果を保存
            boolean alreadyRegistered = false;

            for (Round savedRound : player.getRoundResults()) {
                if (savedRound.getNumber() == round.getNumber()) {
                    alreadyRegistered = true;
                    break;
                }
            }

            if (!alreadyRegistered) {
                player.getRoundResults().add(round);
            }
            // ⑪ JSPに表示する情報を渡す
            request.setAttribute("round", round);
            request.setAttribute("matchedRoles", matchedRoles);
            request.setAttribute("score", score);
            request.setAttribute("target", target);
            request.setAttribute("passed", passed);

            // ⑫ 結果画面へ遷移
            request.getRequestDispatcher("/result.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            // DB取得失敗時は処理を中止
            throw new ServletException(
                    "役一覧の取得に失敗しました", e);
        }
    }
}
