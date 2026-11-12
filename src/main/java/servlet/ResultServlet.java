
package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Player;
import model.Round;
import service.RoleService;
import service.ScoreService;

@WebServlet("/result")
public class ResultServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ④の食材取得処理との接続は後で追加する
    	
    	
    	// 役判定・得点計算サービスを準備する
RoleService roleService = new RoleService();
ScoreService scoreService = new ScoreService();

HttpSession session = request.getSession(false);
Player player = (session != null)
        ? (Player) session.getAttribute("player")
        : null;

if (player == null) {
    response.sendRedirect(request.getContextPath() + "/start");
    return;
}
Round round = new Round();
round.setNumber(player.getRoundNo());
round.setFoodHand(player.getFoodHand());



    }
}

