package user;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

// ※Tomcat 9以前の場合は jakarta を javax に変更してください
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/user/BookAddAction")
public class BookAddAction extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 文字化け対策
        request.setCharacterEncoding("UTF-8");

        // パラメータの取得
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String publisher = request.getParameter("publisher");
        String price = request.getParameter("price");
        String[] genres = request.getParameterValues("genre");
        String stock = request.getParameter("stock");
        String note = request.getParameter("note");

        // エラーメッセージを格納するリスト
        List<String> errors = new ArrayList<>();

        // 1. タイトルの必須チェック
        if (title == null || title.trim().isEmpty()) {
            errors.add("タイトルは必須入力です。");
        }

        // 2. 著者の文字数チェック（10文字以内）
        if (author != null && author.length() > 10) {
            errors.add("著者は10文字以内です。");
        }

        // 3. 価格の数値・マイナスチェック
        if (price != null && !price.trim().isEmpty()) {
            try {
                int priceNum = Integer.parseInt(price.trim());
                if (priceNum < 0) {
                    errors.add("価格は0以上です。");
                }
            } catch (NumberFormatException e) {
                errors.add("価格は数値入力です。");
            }
        } else {
            // 未入力時も数値以外として扱う場合
            errors.add("価格は数値入力です。");
        }

        // 4. ジャンルの選択数チェック（1つ以上3つ以下）
        if (genres == null || genres.length == 0) {
            errors.add("ジャンルを選択してください。");
        } else if (genres.length >= 4) {
            errors.add("ジャンルの選択は3つまでです。");
        }

        // 入力値をリクエストスコープに保存（確認画面・再入力画面の両方で使用）
        request.setAttribute("title", title);
        request.setAttribute("author", author);
        request.setAttribute("publisher", publisher);
        request.setAttribute("price", price);
        request.setAttribute("genres", genres);
        request.setAttribute("stock", stock);
        request.setAttribute("note", note);

        // 遷移先の決定
        String forwardPath;
        if (!errors.isEmpty()) {
            // 異常な入力時：エラーメッセージを持たせて入力画面へ戻る
            request.setAttribute("errors", errors);
            forwardPath = "/user/bookadd.jsp";
        } else {
            // 正常な入力時：確認画面へ遷移
            forwardPath = "/user/bookadd-confirm.jsp";
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher(forwardPath);
        dispatcher.forward(request, response);
    }
}