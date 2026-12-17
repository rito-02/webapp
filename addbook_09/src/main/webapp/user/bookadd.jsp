<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Arrays" %>
<%
    // サーブレットから戻ってきた際のエラーメッセージ・入力値の取得
    List<String> errors = (List<String>) request.getAttribute("errors");
    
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
    if (stock == null) stock = "あり"; // デフォルト選択
    if (note == null) note = "";
    
    List<String> genreList = (genres != null) ? Arrays.asList(genres) : Arrays.asList();
%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>書籍登録画面</title>
<style>
    body { font-family: sans-serif; }
    .error-msg { color: red; font-weight: bold; margin-bottom: 15px; }
    .error-msg p { margin: 2px 0; }
    table { border-collapse: collapse; }
    th { text-align: left; padding: 5px 10px 5px 0; vertical-align: top; font-weight: normal; }
    td { padding: 5px 0; }
    .btn-area { margin-top: 15px; margin-left: 200px; }
</style>
</head>
<body>

    <h2>■書籍在庫管理システム</h2>
    <p>【書籍登録画面】</p>

    <%-- エラーメッセージ表示エリア --%>
    <% if (errors != null && !errors.isEmpty()) { %>
        <div class="error-msg">
            <% for (String err : errors) { %>
                <p>■<%= err %></p>
            <% } %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/user/BookAddAction" method="post">
        <table>
            <tr>
                <th>タイトル</th>
                <td><input type="text" name="title" value="<%= title %>"></td>
            </tr>
            <tr>
                <th>著者</th>
                <td><input type="text" name="author" value="<%= author %>"></td>
            </tr>
            <tr>
                <th>出版社</th>
                <td><input type="text" name="publisher" value="<%= publisher %>"></td>
            </tr>
            <tr>
                <th>価格</th>
                <td><input type="text" name="price" value="<%= price %>"></td>
            </tr>
            <tr>
                <th>ジャンル</th>
                <td>
                    <label><input type="checkbox" name="genre" value="文芸" <%= genreList.contains("文芸") ? "checked" : "" %>>文芸</label>
                    <label><input type="checkbox" name="genre" value="実用" <%= genreList.contains("実用") ? "checked" : "" %>>実用</label>
                    <label><input type="checkbox" name="genre" value="ビジネス" <%= genreList.contains("ビジネス") ? "checked" : "" %>>ビジネス</label>
                    <label><input type="checkbox" name="genre" value="教養" <%= genreList.contains("教養") ? "checked" : "" %>>教養</label>
                    <label><input type="checkbox" name="genre" value="趣味" <%= genreList.contains("趣味") ? "checked" : "" %>>趣味</label>
                </td>
            </tr>
            <tr>
                <th>在庫</th>
                <td>
                    <label><input type="radio" name="stock" value="あり" <%= "あり".equals(stock) ? "checked" : "" %>>あり</label>
                    <label><input type="radio" name="stock" value="なし" <%= "なし".equals(stock) ? "checked" : "" %>>なし</label>
                </td>
            </tr>
            <tr>
                <th>備考</th>
                <td><textarea name="note" rows="4" cols="30"><%= note %></textarea></td>
            </tr>
        </table>
        <div class="btn-area">
            <input type="submit" value="登録">
        </div>
    </form>

</body>
</html>