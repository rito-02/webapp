<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>出力画面（result.jsp）</title>
</head>
<body>
    <h2>result.jsp へ転送されました</h2>
    <p>入力された名前：<%= request.getAttribute("userName") %></p>
    <p>転送方法：<%= request.getAttribute("transferType") %></p>
    <br>
    <a href="<%= request.getContextPath() %>/user/input.jsp">入力画面に戻る</a>
</body>
</html>