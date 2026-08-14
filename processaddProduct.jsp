<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    // 取得表單參數
    String name = request.getParameter("name");
    String category = request.getParameter("category");
    String priceStr = request.getParameter("price");
    String stockStr = request.getParameter("stock");
    String image_url1 = request.getParameter("imageFile1");
    String image_url2 = request.getParameter("imageFile2");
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
        out.println("錯誤：所有欄位皆為必填（`created_date` 除外），請重新輸入！");
        return;
    }

    try {
        int price = Integer.parseInt(priceStr);
        int stock = Integer.parseInt(stockStr);

        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");

        String sqlProduct;
        PreparedStatement pstmtProduct;

        if (createdDate == null || createdDate.trim().isEmpty()) {
            sqlProduct = "INSERT INTO products (name, category, price, stock, image_url, image_url2, image_alt, quote, description, appearance, taste) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pstmtProduct = conn.prepareStatement(sqlProduct);
            pstmtProduct.setString(1, name);
            pstmtProduct.setString(2, category);
            pstmtProduct.setInt(3, price);
            pstmtProduct.setInt(4, stock);
            pstmtProduct.setString(5, image_url1);
            pstmtProduct.setString(6, image_url2);
            pstmtProduct.setString(7, image_alt);
            pstmtProduct.setString(8, quote);
            pstmtProduct.setString(9, description);
            pstmtProduct.setString(10, appearance);
            pstmtProduct.setString(11, taste);
        } else {
            sqlProduct = "INSERT INTO products (name, category, price, stock, image_url, image_url2, image_alt, quote, description, appearance, taste, created_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pstmtProduct = conn.prepareStatement(sqlProduct);
            pstmtProduct.setString(1, name);
            pstmtProduct.setString(2, category);
            pstmtProduct.setInt(3, price);
            pstmtProduct.setInt(4, stock);
            pstmtProduct.setString(5, image_url1);
            pstmtProduct.setString(6, image_url2);
            pstmtProduct.setString(7, image_alt);
            pstmtProduct.setString(8, quote);
            pstmtProduct.setString(9, description);
            pstmtProduct.setString(10, appearance);
            pstmtProduct.setString(11, taste);
            pstmtProduct.setString(12, createdDate);
        }

        pstmtProduct.executeUpdate();
        pstmtProduct.close();
        conn.close();

        response.sendRedirect("ProductManagement.jsp");
    } catch (Exception e) {
        out.println("新增商品失敗：" + e.getMessage());
    }
%>