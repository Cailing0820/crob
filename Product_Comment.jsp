<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="account_check.jspf" %>
<%
    request.setCharacterEncoding("UTF-8");

    String name = request.getParameter("name");
    String ratingStr = request.getParameter("rating");
    String comment = request.getParameter("comment");
    String productIdStr = request.getParameter("product_id");

    if (name == null || ratingStr == null || comment == null || productIdStr == null) {
        out.print("資料不完整！");
        return;
    }

    int rating = Integer.parseInt(ratingStr);
    int productId = Integer.parseInt(productIdStr);

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost/shop?serverTimezone=Asia/Taipei";
        try (Connection con = DriverManager.getConnection(url, "root", "1234")) {
            String sql = "INSERT INTO `comment` (`product_id`, `name`, `rating`, `comment`, `comment_date`) VALUES (?, ?, ?, ?, NOW())";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, productId);
                ps.setString(2, name);
                ps.setInt(3, rating);
                ps.setString(4, comment);
                ps.executeUpdate();
            }
        }
        response.sendRedirect("Product.jsp?id=" + productId);
    } catch (Exception e) {
        out.println("留言儲存錯誤：" + e.getMessage());
    }
%>
