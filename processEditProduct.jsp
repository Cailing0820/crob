<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    String idStr = request.getParameter("id");
    if (idStr == null || idStr.trim().isEmpty()) {
        out.println("錯誤：缺少 `id`，請從正確的頁面進入！");
        return;
    }
    
    int id = Integer.parseInt(idStr);
    String name = request.getParameter("name");
    String category = request.getParameter("category");
    String priceStr = request.getParameter("price");
    String stockStr = request.getParameter("stock");
    String image_url1 = request.getParameter("image_url1");
    String image_url2 = request.getParameter("image_url2");
    String image_alt = request.getParameter("image_alt");
    String quote = request.getParameter("quote");
    String description = request.getParameter("description");
    String appearance = request.getParameter("appearance");
    String taste = request.getParameter("taste");
    String createdDate = request.getParameter("created_date");

    if (name == null || category == null || priceStr == null || stockStr == null || image_url1 == null || image_url2 == null || image_alt == null ||
        quote == null || description == null || appearance == null || taste == null ||
        name.trim().isEmpty() || category.trim().isEmpty() || priceStr.trim().isEmpty() || stockStr.trim().isEmpty() ||
        image_url1.trim().isEmpty() || image_url2.trim().isEmpty() || image_alt.trim().isEmpty() ||
        quote.trim().isEmpty() || description.trim().isEmpty() || appearance.trim().isEmpty() ||
        taste.trim().isEmpty()) {
        out.println("錯誤：所有欄位皆為必填，請重新輸入！");
        return;
    }

    try {
        int price = Integer.parseInt(priceStr);
        int stock = Integer.parseInt(stockStr);
        if (price < 0 || stock < 0) {
            out.println("錯誤：價格和庫存不能為負數！");
            return;
        }

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");
        String sql = "UPDATE products SET name=?, category=?, price=?, stock=?, image_url=?, image_url2=?, image_alt=?, quote=?, description=?, appearance=?, taste=?, created_date=? WHERE product_id=?";

        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, name);
        pstmt.setString(2, category);
        pstmt.setInt(3, price);
        pstmt.setInt(4, stock);
        pstmt.setString(5, image_url1);
        pstmt.setString(6, image_url2);
        pstmt.setString(7, image_alt);
        pstmt.setString(8, quote);
        pstmt.setString(9, description);
        pstmt.setString(10, appearance);
        pstmt.setString(11, taste);
        pstmt.setString(12, createdDate);
        pstmt.setInt(13, id); 

        pstmt.executeUpdate();
        pstmt.close();
        conn.close();

        response.sendRedirect("ProductManagement.jsp");
    } catch (Exception e) {
        out.println("更新商品失敗：" + e.getMessage());
    }
%>