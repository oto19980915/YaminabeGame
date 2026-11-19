package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Player;

@WebServlet("/SelectActionServlet")
public class SelectActionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // 一応、Playerが空っぽの時はstart.jspに戻る
        if (p == null) {
            response.sendRedirect(
                request.getContextPath() + "/start.jsp");
            return;
        }

        // 手札が5枚以上の場合はアクションを禁止
        if (p.getFoodHand() != null
                && p.getFoodHand().size() >= 5) {

            response.sendRedirect(
                request.getContextPath() + "/gameStart.jsp");
            return;
        }
        
        // gamestart.jspから送られた操作を取得
        String action = request.getParameter("action");

        // 食材を取る場合
        if ("food".equals(action)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/SelectFoodFieldServlet");
            return;
        }

        
        // スペルカードを使う場合
        if ("spell".equals(action)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/ActionSpellcardServlet");
            return;
        }
        
        // 想定外の値(URL直開きなど)が送信された場合
        response.sendError(
                HttpServletResponse.SC_BAD_REQUEST);
	}

}
