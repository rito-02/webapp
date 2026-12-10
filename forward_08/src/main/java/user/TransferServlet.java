package user;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String userName = request.getParameter("userName");
        String action = request.getParameter("action");

        // フォワード時にデータを渡すためリクエストスコープに保存
        request.setAttribute("userName", userName);
        request.setAttribute("transferType", action);

        switch (action) {
            case "forward_jsp":
                // 「result.jsp」にフォワードで転送
                RequestDispatcher rdJsp = request.getRequestDispatcher("/user/result.jsp");
                rdJsp.forward(request, response);
                break;

            case "redirect_jsp":
                // 「result.jsp」にリダイレクトで転送
                response.sendRedirect(request.getContextPath() + "/user/result.jsp");
                break;

            case "forward_servlet":
                // 「UserAddServlet.java」にフォワードで転送
                RequestDispatcher rdServlet = request.getRequestDispatcher("/UserAddServlet");
                rdServlet.forward(request, response);
                break;

            case "redirect_servlet":
                // 「UserAddServlet.java」にリダイレクトで転送
                response.sendRedirect(request.getContextPath() + "/UserAddServlet");
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/user/input.jsp");
                break;
        }
    }
}