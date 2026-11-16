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

    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // 4つの食材フィールドをJSPへ渡す
        request.setAttribute("Umi", p.getUmi());
        request.setAttribute("Tahata", p.getTahata());
        request.setAttribute("Bokuzyou", p.getBokuzyou());
        request.setAttribute("Mise", p.getMise());

        // 食材フィールド選択画面へ遷移
        request.getRequestDispatcher("/selectFoodField.jsp")
               .forward(request, response);
	}

    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // セッションからPlayerを取得
        HttpSession session = request.getSession();
        Player p = (Player) session.getAttribute("player");

        // hiddenで送られたフィールドIDを取得
        String value = request.getParameter("foodFieldId");
        int foodFieldId = Integer.parseInt(value);

        // 食材を1枚取得
        GetFood getFood = new GetFood();
        getFood.execute(p, foodFieldId);

        // ゲーム画面へ戻る
        response.sendRedirect(
                request.getContextPath() + "/gameStart.jsp");
	}
    
}
