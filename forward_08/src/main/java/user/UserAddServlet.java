package user;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UserAddServlet")
public class UserAddServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // リダイレクト時はGETリクエストとして到達する
        outputHtml(request, response, "リダイレクト (GET)");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // フォワード時は元のPOSTリクエストのまま到達する
        outputHtml(request, response, "フォワード (POST)");
    }

    private void outputHtml(HttpServletRequest request, HttpServletResponse response, String method) 
            throws IOException {
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();

        String userName = (String) request.getAttribute("userName");

        out.println("<!DOCTYPE html>");
        out.println("<html><head><meta charset='UTF-8'><title>出力画面（UserAddServlet）</title></head><body>");
        out.println("<h2>UserAddServlet.java へ転送されました</h2>");
        out.println("<p>到達方法：" + method + "</p>");
        out.println("<p>入力された名前：" + userName + "</p>");
        out.println("<br><a href='" + request.getContextPath() + "/user/input.jsp'>入力画面に戻る</a>");
        out.println("</body></html>");
    }
}