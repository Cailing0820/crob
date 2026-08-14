<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="admin_check.jspf" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>商品管理後台</title>
    <style>
        body {
            font-family: Tahoma, Arial, sans-serif;
            font-size: 18px; 
            color: #624931;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            min-width: 2000px;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 5px;
            text-align: center;
        }
        th {
            background-color: #caa88d;
            color: white;
        }
        .btn {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            text-decoration: none;
            cursor: pointer;
            border-radius: 4px;
            margin: 5px;
            font-size: 22px;
        }
        .table-container {
            overflow-x: auto;
            width: 100%;
        }
    </style>
</head>
<body>
    <h1>親愛的管理員，歡迎來到商品管理！</h1>
    
    <!-- 回商店首頁按鈕 -->
    <a href="index.jsp"><button type="button" class="btn">回商店首頁</button></a>
    <!-- 回管理後臺首頁按鈕 -->
    <a href="admin_home.jsp"><button type="button" class="btn">回管理後臺首頁</button></a>
    <!-- 新增商品按鈕 -->
    <a href="addProduct.jsp" class="btn">新增商品</a>
    <!-- 管理訂單按鈕 -->
    <a href="admin_order.jsp" class="btn">管理訂單</a>
    <!-- 管理優惠券按鈕 -->
    <a href="admin.jsp" class="btn">管理優惠券</a>
    <a href="admin_logout.jsp" >登出</a>
    <h3>左右滑動查看更多信息</h3>
    
    <hr/>
    
    <div class="table-container">
        <table>
            <tr>
                <th>動作</th>
                <th>商品編號</th>
                <th>商品名稱</th>
                <th>分類</th>
                <th>價格</th>
                <th>庫存</th>
                <th>圖片一</th>
                <th>圖片二</th>
                <th>圖片替代文字</th>
                <th>餅乾語錄</th>
                <th>描述</th>
                <th>外觀描述</th>
                <th>口味描述</th>
                <th>建立日期</th>
            </tr>
<%
    String dbURL = "jdbc:mysql://localhost:3306/shop?serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "1234";
    
    Connection conn = null;
    Statement stmt = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
        stmt = conn.createStatement();
        String query = "SELECT * FROM products ORDER BY product_id ASC";
        ResultSet rs = stmt.executeQuery(query);
        while(rs.next()){
            int id = rs.getInt("product_id");
            String imageURL = rs.getString("image_url");
            String imageURL2 = rs.getString("image_url2");
            String imageAlt = rs.getString("image_alt");
            String name = rs.getString("name");
            String category = rs.getString("category");
            String quote = rs.getString("quote");
            int price = rs.getInt("price");
            int stock = rs.getInt("stock");
            String description = rs.getString("description");
            String appearance = rs.getString("appearance");
            String taste = rs.getString("taste"); 
            Date createdDate = rs.getDate("created_date");
%>
            <tr>
                <!-- 動作 -->
                <td style="width: 100px;">
                    <a href="editProduct.jsp?id=<%= id %>">修改</a> |
                    <a href="deleteProduct.jsp?id=<%= id %>" onclick="return confirm('確定要刪除嗎？');">刪除</a>
                </td>
                <!-- 商品編號 -->
                <td><%= id %></td>
                <!-- 商品名稱 -->
                <td style="width: 100px;"><%= name %></td>
                <!-- 分類 -->
                <td><%= category %></td>
                <!-- 價格 -->
                <td><%= price %></td>
                <!-- 庫存 -->
                <td><%= stock %></td>
                <td>
                    <% if(imageURL != null && !imageURL.trim().isEmpty()) { %>
                        <img src="<%= imageURL %>" alt="圖片一" style="max-width:100px;"/>
                    <% } else { %>
                        無圖片
                    <% } %>
                </td>
                <td>
                    <% if(imageURL2 != null && !imageURL2.trim().isEmpty()) { %>
                        <img src="<%= imageURL2 %>" alt="圖片二" style="max-width:100px;"/>
                    <% } else { %>
                        無圖片
                    <% } %>
                </td>
                <!-- 圖片替代文字 -->
                <td><%= imageAlt %></td>
                <!-- 餅乾語錄 -->
                <td style="width: 200px;"><%= quote %></td>
                <!-- 描述 -->
                <td style="width: 200px;"><%= description %></td>
                <!-- 外觀描述 -->
                <td style="width: 200px;"><%= appearance %></td>
                <!-- 口味描述 -->
                <td style="width: 300px;"><%= taste %></td>
                <!-- 建立日期 -->
                <td><%= createdDate %></td>
            </tr>
<%
        }
        rs.close();
    } catch(Exception e) {
        out.println("<tr><td colspan='14'>資料庫錯誤：" + e.getMessage() + "</td></tr>");
    } finally {
        if(stmt != null) { stmt.close(); }
        if(conn != null) { conn.close(); }
    }
%>
        </table>
    </div>
</body>
</html>