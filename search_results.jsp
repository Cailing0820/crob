<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>

<!DOCTYPE html>
<html lang="zh-Hant">
<head>
    <meta charset="UTF-8">
    <title>搜尋結果</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        h2 {
            color: #333;
        }
        ul {
            list-style-type: none;
            padding-left: 0;
        }
        li {
            margin: 10px 0;
        }
        a {
            text-decoration: none;
            color: #007BFF;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%
    String keyword = request.getParameter("query");
    if (keyword != null && !keyword.trim().isEmpty()) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost/shop?serverTimezone=UTC", "root", "1234");

            keyword = keyword.replace("%", "\\%").replace("_", "\\_");  
            String sql = "SELECT product_id, name FROM products WHERE name LIKE ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            rs = ps.executeQuery();

            List<String[]> results = new ArrayList<>();
            while (rs.next()) {
                String productName = rs.getString("name").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
                String productId = rs.getString("product_id");
                results.add(new String[]{productName, productId});
            }

            if (!results.isEmpty()) {
%>
                <h2>搜尋結果：「<%= keyword %>」</h2>
                <ul>
                    <% for (String[] item : results) { %>
                        <li><a href="Product.jsp?id=<%= item[1] %>"><%= item[0] %></a></li>
                    <% } %>
                </ul>
<%
            } else {
                out.println("<h3 style='color:red;'>查無相關商品：「" + keyword + "」</h3>");
            }

        } catch (Exception e) {
            out.println("<p style='color:red;'>錯誤：" + e.getMessage() + "</p>");
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) { e.printStackTrace(); }
            if (ps != null) try { ps.close(); } catch (Exception e) { e.printStackTrace(); }
            if (con != null) try { con.close(); } catch (Exception e) { e.printStackTrace(); }
        }
    } else {
        out.println("<p style='color:red;'>請輸入關鍵字！</p>");
    }
%>
<a href="All_products.jsp" style="display: inline-block; padding: 10px 20px; background-color: #007BFF; color: white; text-decoration: none; border-radius: 5px;">
    返回所有商品
</a>
</body>
</html>