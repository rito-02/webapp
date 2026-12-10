<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>課題8：フォワードとリダイレクト</title>
</head>
<body>
    <h2>ユーザー登録（転送テスト）</h2>
    <form action="<%= request.getContextPath() %>/TransferServlet" method="post">
        <div>
            <label>名前：</label>
            <input type="text" name="userName" required>
        </div>
        <br>
        <div>
            <button type="submit" name="action" value="forward_jsp">
                「result.jsp」にフォワードで転送
            </button><br><br>
            <button type="submit" name="action" value="redirect_jsp">
                「result.jsp」にリダイレクトで転送
            </button><br><br>
            <button type="submit" name="action" value="forward_servlet">
                「UserAddServlet.java」にフォワードで転送
            </button><br><br>
            <button type="submit" name="action" value="redirect_servlet">
                「UserAddServlet.java」にリダイレクトで転送
            </button>
        </div>
    </form>
</body>
</html>