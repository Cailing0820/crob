<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    String idStr = request.getParameter("id");
    if (idStr == null || idStr.trim().isEmpty()) {
        out.println("錯誤：缺少 `id`，請從正確的頁面進入！");
        return;
    }
    
    int id = Integer.parseInt(idStr);

    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");
    String sql = "SELECT * FROM products WHERE product_id = ?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setInt(1, id);
    
    ResultSet rs = pstmt.executeQuery();

    if (rs.next()) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>編輯商品</title>
    <style>
        body { font-family: Arial, sans-serif; font-size: 18px; color: #624931; }
        form { max-width: 400px; margin: auto; display: flex; flex-direction: column; text-align: left; }
        label { margin-top: 10px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; }
        button { margin-top: 20px; padding: 10px; font-size: 16px; cursor: pointer; }
    </style>
</head>
<body>
    <h1 style="text-align: center;">編輯商品</h1>
    <form action="processEditProduct.jsp" method="post">
        <input type="hidden" name="id" value="<%= id %>">

        <label>商品名稱：</label>
        <input type="text" name="name" value="<%= rs.getString("name") %>" required>

        <label>分類：</label>
        <input type="text" name="category" value="<%= rs.getString("category") %>" required>

        <label>價格：</label>
        <input type="number" name="price" value="<%= rs.getInt("price") %>" required min="0">

        <label>庫存：</label>
        <input type="number" name="stock" value="<%= rs.getInt("stock") %>" required min="0">

        <label>圖片一 URL：</label>
        <input type="text" name="image_url1" value="<%= rs.getString("image_url") %>">

        <label>圖片二 URL：</label>
        <input type="text" name="image_url2" value="<%= rs.getString("image_url2") %>">

        <label>圖片替代文字：</label>
        <input type="text" name="image_alt" value="<%= rs.getString("image_alt") %>" required>

        <label>餅乾語錄：</label>
        <input type="text" name="quote" value="<%= rs.getString("quote") %>" required>

        <label>描述：</label>
        <textarea name="description" required><%= rs.getString("description") %></textarea>

        <label>外觀描述：</label>
        <textarea name="appearance" required><%= rs.getString("appearance") %></textarea>

        <label>口味描述：</label>
        <textarea name="taste" required><%= rs.getString("taste") %></textarea>

        <label>建立日期（可留空，系統自動補正）：</label>
        <input type="date" name="created_date" value="<%= rs.getString("created_date") %>">

        <button type="submit">更新商品</button>
    </form>
</body>
</html>
<%
    } else {
        out.println("<h2>錯誤：找不到該商品！請返回管理頁面。</h2>");
    }

    rs.close();
    pstmt.close();
    conn.close();
%>