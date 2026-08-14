<%@ page import="java.sql.*" %>

<%
    String idStr = request.getParameter("id");
    if (idStr == null || idStr.trim().isEmpty()) {
        out.println("錯誤：缺少 `id`，請從正確的頁面進入！");
        return;
    }

    int id = Integer.parseInt(idStr);

    try {
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/shop?serverTimezone=UTC", "root", "1234");

        String sqlComment = "DELETE FROM comment WHERE product_id = ?";
        PreparedStatement pstmtComment = conn.prepareStatement(sqlComment);
        pstmtComment.setInt(1, id);
        pstmtComment.executeUpdate();
        pstmtComment.close();

        String sqlProduct = "DELETE FROM products WHERE product_id = ?";
        PreparedStatement pstmtProduct = conn.prepareStatement(sqlProduct);
        pstmtProduct.setInt(1, id);
        int rowsAffected = pstmtProduct.executeUpdate();
        pstmtProduct.close();

        conn.close();

        if (rowsAffected > 0) {
            response.sendRedirect("ProductManagement.jsp");
        } else {
            out.println("<h2>錯誤：找不到該商品，請返回管理頁面。</h2>");
        }
    } catch (Exception e) {
        out.println("刪除商品失敗：" + e.getMessage());
    }
%>