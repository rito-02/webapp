<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%
    String title = (String) request.getAttribute("title");
    String author = (String) request.getAttribute("author");
    String publisher = (String) request.getAttribute("publisher");
    String price = (String) request.getAttribute("price");
    String[] genres = (String[]) request.getAttribute("genres");
    String stock = (String) request.getAttribute("stock");
    String note = (String) request.getAttribute("note");

    if (title == null) title = "";
    if (author == null) author = "";
    if (publisher == null) publisher = "";
    if (price == null) price = "";
    if (stock == null) stock = "";
    if (note == null) note = "";

    List<String> genreList = (genres != null) ? Arrays.asList(genres) : Arrays.asList();
%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>書籍登録確認画面</title>
<style>
    body { font-family: sans-serif; }
    table { border-collapse: collapse; }
    th { text-align: left; padding: 5px 10px 5px 0; vertical-align: top; font-weight: normal; }
    td { padding: 5px 0; }
    .btn-area { margin-top: 15px; margin-left: 200px; }
</style>
</head>
<body>

    <h2>■書籍在庫管理システム</h2>
    <p>【書籍登録確認画面】</p>

    <table>
        <tr>
            <th>タイトル</th>
            <td><input type="text" value="<%= title %>" disabled></td>
        </tr>
        <tr>
            <th>著者</th>
            <td><input type="text" value="<%= author %>" disabled></td>
        </tr>
        <tr>
            <th>出版社</th>
            <td><input type="text" value="<%= publisher %>" disabled></td>
        </tr>
        <tr>
            <th>価格</th>
            <td><input type="text" value="<%= price %>" disabled></td>
        </tr>
        <tr>
            <th>ジャンル</th>
            <td>
                <label><input type="checkbox" <%= genreList.contains("文芸") ? "checked" : "" %> disabled>文芸</label>
                <label><input type="checkbox" <%= genreList.contains("実用") ? "checked" : "" %> disabled>実用</label>
                <label><input type="checkbox" <%= genreList.contains("ビジネス") ? "checked" : "" %> disabled>ビジネス</label>
                <label><input type="checkbox" <%= genreList.contains("教養") ? "checked" : "" %> disabled>教養</label>
                <label><input type="checkbox" <%= genreList.contains("趣味") ? "checked" : "" %> disabled>趣味</label>
            </td>
        </tr>
        <tr>
            <th>在庫</th>
            <td>
                <label><input type="radio" <%= "あり".equals(stock) ? "checked" : "" %> disabled>あり</label>
                <label><input type="radio" <%= "なし".equals(stock) ? "checked" : "" %> disabled>なし</label>
            </td>
        </tr>
        <tr>
            <th>備考</th>
            <td><textarea rows="4" cols="30" disabled><%= note %></textarea></td>
        </tr>
    </table>

    <div class="btn-area">
        <button type="button" onclick="history.back()">キャンセル</button>
    </div>

</body>
</html>