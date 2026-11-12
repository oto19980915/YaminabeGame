package servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Player;

/**
 * Servlet implementation class SelectActionServlet
 */
@WebServlet("/SelectActionServlet")
public class SelectActionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // Gamestart.jspから送られた操作を取得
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
